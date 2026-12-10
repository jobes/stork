import 'dart:async';

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/services/cannelloni_service_io.dart';
import '../../data/repositories/dronecan_messages_repository_impl.dart';
import '../../domain/models/dronecan_message_log.dart';
import '../../domain/repositories/dronecan_messages_repository.dart';

part 'dronecan_messages_provider.g.dart';

@Riverpod(keepAlive: true)
DroneCanMessagesRepository droneCanMessagesRepository(Ref ref) =>
    DroneCanMessagesRepositoryImpl(
      ref.watch(cannelloniServiceProvider.notifier),
    );

@Riverpod(keepAlive: true)
class DroneCanMessages extends _$DroneCanMessages {
  late DroneCanMessageLog log;
  bool failed = false;
  @override
  int build() {
    log = DroneCanMessageLog();
    failed = false;
    var dirty = false;
    final repository = ref.watch(droneCanMessagesRepositoryProvider);
    final subscription = repository.watch().listen(
      (transfer) {
        if (log.paused) return;
        log.receive(transfer, repository.nameOf(transfer));
        failed = false;
        dirty = true;
      },
      onError: (Object error, StackTrace stack) {
        failed = true;
        dirty = true;
      },
    );
    final timer = Timer.periodic(const Duration(milliseconds: 200), (_) {
      if (dirty) {
        dirty = false;
        state++;
      }
    });
    ref.onDispose(() {
      subscription.cancel();
      timer.cancel();
    });
    return 0;
  }

  void toggle() {
    if (log.paused) {
      final filter = log.filter;
      log = DroneCanMessageLog()..filter = filter;
      failed = false;
    } else {
      log.paused = true;
    }
    state++;
  }

  void filter(DroneCanMessageFilter filter) {
    log.filter = filter;
    state++;
  }

  DroneCanMessageDetails decode(DroneCanLogEntry entry) =>
      ref.read(droneCanMessagesRepositoryProvider).decode(entry.transfer);
}
