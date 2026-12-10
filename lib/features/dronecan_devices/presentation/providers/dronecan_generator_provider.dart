import 'dart:async';

import 'package:clock/clock.dart';
import 'package:flutter/widgets.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/services/cannelloni_service_io.dart';
import '../../data/repositories/dronecan_generator_repository_impl.dart';
import '../../domain/models/dronecan_generator.dart';
import '../../domain/repositories/dronecan_generator_repository.dart';

part 'dronecan_generator_provider.g.dart';

@Riverpod(keepAlive: true)
DroneCanGeneratorRepository droneCanGeneratorRepository(Ref ref) =>
    DroneCanGeneratorRepositoryImpl(
      ref.watch(cannelloniServiceProvider.notifier),
    );

@Riverpod(keepAlive: true)
Stream<DroneCanGeneratorConnection> droneCanGeneratorConnection(Ref ref) =>
    ref.watch(droneCanGeneratorRepositoryProvider).watchConnection();

/// Each message owns its draft, immutable active payload and repeat timer.
/// The app session survives route changes and never resumes automatically.
@Riverpod(keepAlive: true)
class DroneCanGenerator extends _$DroneCanGenerator
    with WidgetsBindingObserver {
  final _timers = <int, Timer>{};
  final _activeMessages = <int, DroneCanGeneratedMessage>{};
  int _nextId = 1;

  @override
  DroneCanGeneratorState build() {
    WidgetsBinding.instance.addObserver(this);
    ref.onDispose(() {
      for (final timer in _timers.values) {
        timer.cancel();
      }
      _timers.clear();
      _activeMessages.clear();
      WidgetsBinding.instance.removeObserver(this);
    });
    ref.listen(droneCanGeneratorConnectionProvider, (_, next) {
      if (state.runningCount > 0 &&
          (next.value?.ready != true || next.hasError)) {
        stopAll(DroneCanGeneratorStopReason.disconnected);
      }
    });
    _nextId = 1;
    return DroneCanGeneratorState(selectedId: 1, messages: [_newMessage(1)]);
  }

  DroneCanGeneratorMessageState _newMessage(int id) =>
      DroneCanGeneratorMessageState(
        id: id,
        values: DroneCanMessageTemplate.engineRpm.defaults,
      );

  DroneCanGeneratorMessageState? _message(int id) =>
      state.messages.where((message) => message.id == id).firstOrNull;

  void _update(
    int id,
    DroneCanGeneratorMessageState Function(DroneCanGeneratorMessageState)
    update,
  ) {
    state = state.copyWith(
      messages: [
        for (final message in state.messages)
          if (message.id == id) update(message) else message,
      ],
    );
  }

  int addMessage() {
    final id = ++_nextId;
    state = state.copyWith(
      messages: [...state.messages, _newMessage(id)],
      selectedId: id,
    );
    return id;
  }

  void selectMessage(int id) {
    if (_message(id) != null) state = state.copyWith(selectedId: id);
  }

  void removeMessage(int id) {
    if (state.messages.length == 1 || _message(id) == null) return;
    _timers.remove(id)?.cancel();
    _activeMessages.remove(id);
    final messages = state.messages
        .where((message) => message.id != id)
        .toList();
    state = state.copyWith(
      messages: messages,
      selectedId: state.selectedId == id ? messages.first.id : state.selectedId,
    );
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.hidden ||
        state == AppLifecycleState.paused ||
        state == AppLifecycleState.detached) {
      if (this.state.runningCount > 0) {
        stopAll(DroneCanGeneratorStopReason.background);
      }
    }
  }

  void selectTemplate(DroneCanMessageTemplate template) {
    final selected = state.selected;
    if (selected.running || selected.template == template) return;
    _update(
      selected.id,
      (message) => message.copyWith(
        template: template,
        values: template.defaults,
        unappliedChanges: false,
        stopReason: null,
        sentCount: 0,
        lastSentAt: null,
      ),
    );
  }

  void editValue(String field, String value) {
    final selected = state.selected;
    if (selected.running && (field == 'id' || field == 'signature')) return;
    _update(
      selected.id,
      (message) => message.copyWith(
        values: {
          ...message.values,
          field: value,
          if (message.template == DroneCanMessageTemplate.engineStatus &&
              field == 'cylinder_count')
            for (
              var cylinder = 1;
              cylinder <=
                  (int.tryParse(value) ?? 0).clamp(
                    0,
                    DroneCanMessageTemplate.maxCylinders,
                  );
              cylinder++
            )
              for (final entry in DroneCanMessageTemplate.cylinderDefaults(
                cylinder,
              ).entries)
                entry.key: message.values[entry.key] ?? entry.value,
        },
        unappliedChanges: message.running,
      ),
    );
  }

  void editInterval(String interval) {
    if (state.selected.running) return;
    _update(
      state.selectedId,
      (message) => message.copyWith(interval: interval),
    );
  }

  DroneCanGeneratedMessage prepare() => ref
      .read(droneCanGeneratorRepositoryProvider)
      .prepare(state.selected.template, state.selected.values);

  String? get invalidField {
    try {
      prepare();
      return null;
    } on DroneCanGeneratorValidation catch (error) {
      return error.field;
    }
  }

  int? get intervalMilliseconds {
    final value = int.tryParse(state.selected.interval.trim());
    // Bound each repeating stream to at most 10 Hz.
    return value != null && value >= 100 && value <= 60000 ? value : null;
  }

  bool get ready =>
      ref.read(droneCanGeneratorConnectionProvider).value?.ready == true;

  bool sendOnce() {
    if (state.selected.running || !ready || invalidField != null) return false;
    return _send(state.selectedId, prepare());
  }

  void start() {
    final selected = state.selected;
    final milliseconds = intervalMilliseconds;
    if (selected.running ||
        !ready ||
        invalidField != null ||
        milliseconds == null) {
      return;
    }
    final lifecycle = WidgetsBinding.instance.lifecycleState;
    if (lifecycle == AppLifecycleState.hidden ||
        lifecycle == AppLifecycleState.paused ||
        lifecycle == AppLifecycleState.detached) {
      return;
    }
    final id = selected.id;
    final payload = prepare();
    _activeMessages[id] = payload;
    _update(
      id,
      (message) => message.copyWith(
        running: true,
        unappliedChanges: false,
        sentCount: 0,
        lastSentAt: null,
        stopReason: null,
      ),
    );
    if (!_send(id, payload)) return;
    _timers[id] = Timer.periodic(Duration(milliseconds: milliseconds), (_) {
      if (!ready) {
        stopAll(DroneCanGeneratorStopReason.disconnected);
        return;
      }
      final active = _activeMessages[id];
      if (active != null) _send(id, active);
    });
  }

  void applyValues() {
    if (!state.selected.running || invalidField != null) return;
    _activeMessages[state.selectedId] = prepare();
    _update(
      state.selectedId,
      (message) => message.copyWith(unappliedChanges: false),
    );
  }

  bool _send(int id, DroneCanGeneratedMessage payload) {
    try {
      ref.read(droneCanGeneratorRepositoryProvider).send(payload);
      _update(
        id,
        (message) => message.copyWith(
          sentCount: message.sentCount + 1,
          lastSentAt: clock.now(),
          stopReason: null,
        ),
      );
      return true;
    } catch (error, stack) {
      debugPrint('DroneCAN test broadcast failed: $error\n$stack');
      _stop(id, DroneCanGeneratorStopReason.failed);
      state = state.copyWith(notice: DroneCanGeneratorStopReason.failed);
      return false;
    }
  }

  void _stop(int id, DroneCanGeneratorStopReason reason) {
    _timers.remove(id)?.cancel();
    _activeMessages.remove(id);
    _update(
      id,
      (message) => message.copyWith(
        running: false,
        unappliedChanges: false,
        stopReason: reason,
      ),
    );
  }

  void stop([
    DroneCanGeneratorStopReason reason = DroneCanGeneratorStopReason.user,
  ]) => _stop(state.selectedId, reason);

  void stopAll([
    DroneCanGeneratorStopReason reason = DroneCanGeneratorStopReason.user,
  ]) {
    for (final timer in _timers.values) {
      timer.cancel();
    }
    _timers.clear();
    _activeMessages.clear();
    state = state.copyWith(
      messages: [
        for (final message in state.messages)
          if (message.running)
            message.copyWith(
              running: false,
              unappliedChanges: false,
              stopReason: reason,
            )
          else
            message,
      ],
      notice: reason == DroneCanGeneratorStopReason.user ? null : reason,
    );
  }

  void dismissNotice() => state = state.copyWith(notice: null);
}
