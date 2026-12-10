import 'package:fake_async/fake_async.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stork/core/native/dronecan/stork_engine_rpm.dart';
import 'package:stork/core/native/dronecan/ice_status.dart';
import 'package:stork/features/dronecan_devices/domain/models/dronecan_generator.dart';
import 'package:stork/features/dronecan_devices/presentation/providers/dronecan_generator_provider.dart';

import '../../helpers/fake_dronecan_generator_repository.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  void session(
    void Function(FakeAsync, ProviderContainer, FakeDroneCanGeneratorRepository)
    run,
  ) {
    fakeAsync((async) {
      final repository = FakeDroneCanGeneratorRepository();
      final container = ProviderContainer(
        overrides: [
          droneCanGeneratorRepositoryProvider.overrideWith((ref) => repository),
        ],
      );
      container.listen(droneCanGeneratorProvider, (_, _) {});
      async.flushMicrotasks();
      try {
        run(async, container, repository);
      } finally {
        container.dispose();
        repository.changes.close();
        async.flushMicrotasks();
      }
      expect(async.periodicTimerCount, 0);
    });
  }

  test('one click sends one message and never creates a timer', () {
    session((async, container, repository) {
      final controller = container.read(droneCanGeneratorProvider.notifier);
      controller.sendOnce();
      async.elapse(const Duration(seconds: 5));
      expect(repository.messages.length, 1);
      expect(container.read(droneCanGeneratorProvider).selected.sentCount, 1);
      expect(container.read(droneCanGeneratorProvider).selected.running, false);
    });
  });

  test('repeat starts immediately, applies complete values and stops', () {
    session((async, container, repository) {
      final controller = container.read(droneCanGeneratorProvider.notifier);
      controller.start();
      controller.start(); // Duplicate starts must not create another timer.
      expect(repository.messages.length, 1);
      controller.editValue('engine_speed_rpm', '3');
      async.elapse(const Duration(milliseconds: 500));
      expect(
        StorkEngineRpm.fromPayload(repository.messages.last.payload)
            .engineSpeedRpm,
        2500,
      );
      controller.editValue('engine_speed_rpm', '3000');
      controller.editValue('engine_load_percent', '70');
      controller.applyValues();
      async.elapse(const Duration(milliseconds: 500));
      final updated = StorkEngineRpm.fromPayload(
        repository.messages.last.payload,
      );
      expect(updated.engineSpeedRpm, 3000);
      expect(updated.engineLoadPercent, 70);
      controller.stop();
      async.elapse(const Duration(seconds: 5));
      expect(repository.messages.length, 3);
      expect(
        container.read(droneCanGeneratorProvider).selected.unappliedChanges,
        false,
      );
    });
  });

  test('invalid draft cannot replace the running payload', () {
    session((async, container, repository) {
      final controller = container.read(droneCanGeneratorProvider.notifier);
      controller.start();
      controller.editValue('engine_speed_rpm', '-1');
      controller.applyValues();
      controller.selectTemplate(DroneCanMessageTemplate.fuel);
      controller.editInterval('100');
      async.elapse(const Duration(milliseconds: 500));
      expect(repository.messages.length, 2);
      expect(
        StorkEngineRpm.fromPayload(repository.messages.last.payload)
            .engineSpeedRpm,
        2500,
      );
      expect(
        container.read(droneCanGeneratorProvider).selected.interval,
        '500',
      );
      expect(
        container.read(droneCanGeneratorProvider).selected.template,
        DroneCanMessageTemplate.engineRpm,
      );
    });
  });

  test('disconnect stops immediately and reconnect does not restart', () {
    session((async, container, repository) {
      final controller = container.read(droneCanGeneratorProvider.notifier);
      controller.start();
      repository.updateConnection(const DroneCanGeneratorConnection());
      async.flushMicrotasks();
      expect(container.read(droneCanGeneratorProvider).selected.running, false);
      expect(
        container.read(droneCanGeneratorProvider).selected.stopReason,
        DroneCanGeneratorStopReason.disconnected,
      );
      repository.updateConnection(
        const DroneCanGeneratorConnection(nodeId: 43),
      );
      async.flushMicrotasks();
      async.elapse(const Duration(seconds: 5));
      expect(repository.messages.length, 1);
      controller.start();
      expect(repository.messages.length, 2);
    });
  });

  test('anonymous node cannot send', () {
    session((async, container, repository) {
      repository.updateConnection(const DroneCanGeneratorConnection(nodeId: 0));
      async.flushMicrotasks();
      final controller = container.read(droneCanGeneratorProvider.notifier);
      controller.sendOnce();
      controller.start();
      expect(repository.messages, isEmpty);
    });
  });

  test('background stops and lifecycle resume never restarts', () {
    session((async, container, repository) {
      final controller = container.read(droneCanGeneratorProvider.notifier);
      controller.start();
      controller.didChangeAppLifecycleState(AppLifecycleState.hidden);
      controller.didChangeAppLifecycleState(AppLifecycleState.resumed);
      async.elapse(const Duration(seconds: 5));
      expect(repository.messages.length, 1);
      expect(
        container.read(droneCanGeneratorProvider).selected.stopReason,
        DroneCanGeneratorStopReason.background,
      );
    });
  });

  test('send failure cancels timer and preserves draft', () {
    session((async, container, repository) {
      final controller = container.read(droneCanGeneratorProvider.notifier);
      controller.start();
      repository.fail = true;
      async.elapse(const Duration(milliseconds: 500));
      async.elapse(const Duration(seconds: 5));
      expect(repository.messages.length, 1);
      expect(container.read(droneCanGeneratorProvider).selected.running, false);
      expect(
        container.read(droneCanGeneratorProvider).selected.stopReason,
        DroneCanGeneratorStopReason.failed,
      );
      expect(
        container
            .read(droneCanGeneratorProvider)
            .selected
            .values['engine_speed_rpm'],
        '2500',
      );
    });
  });

  test(
    'CHT cylinder drafts are retained and atomically applied while repeating',
    () {
      session((async, container, repository) {
        final generator = container.read(droneCanGeneratorProvider.notifier);
        generator.selectTemplate(DroneCanMessageTemplate.engineStatus);
        generator.editValue('cylinder_count', '16');
        generator.editValue('cht_16', '210');
        generator.editValue('egt_16', '750');
        generator.editValue('ignition_timing_deg_16', '-12.5');
        generator.editValue('cylinder_count', '1');
        generator.editValue('cylinder_count', '16');
        expect(
          container.read(droneCanGeneratorProvider).selected.values['cht_16'],
          '210',
        );
        expect(
          container.read(droneCanGeneratorProvider).selected.values['egt_16'],
          '750',
        );
        expect(
          container
              .read(droneCanGeneratorProvider)
              .selected
              .values['ignition_timing_deg_16'],
          '-12.5',
        );
        expect(generator.invalidField, null);
        generator.start();
        expect(
          IceStatus.fromPayload(repository.messages.last.payload)
              .cylinders
              .length,
          16,
        );
        generator.editValue('cylinder_count', '1');
        generator.editValue('cht_1', '160');
        async.elapse(const Duration(milliseconds: 500));
        expect(
          IceStatus.fromPayload(repository.messages.last.payload)
              .cylinders
              .length,
          16,
        );
        generator.applyValues();
        async.elapse(const Duration(milliseconds: 500));
        final updated = IceStatus.fromPayload(repository.messages.last.payload);
        expect(updated.cylinders.length, 1);
        expect(updated.cylinderHeadTemperatures.first, closeTo(433.15, 0.13));
        generator.editValue('cht_1', 'invalid');
        generator.applyValues();
        async.elapse(const Duration(milliseconds: 500));
        expect(
          IceStatus.fromPayload(repository.messages.last.payload)
              .cylinderHeadTemperatures
              .first,
          closeTo(433.15, 0.13),
        );
      });
    },
  );

  test('invalid intervals and drafts never create timers', () {
    session((async, container, repository) {
      final controller = container.read(droneCanGeneratorProvider.notifier);
      for (final value in ['0', '99', '60001', '1.5', '']) {
        controller.editInterval(value);
        controller.start();
      }
      controller.editInterval('500');
      controller.editValue('engine_speed_rpm', 'invalid');
      controller.sendOnce();
      controller.start();
      async.elapse(const Duration(seconds: 5));
      expect(repository.messages, isEmpty);
    });
  });
  test('two independent RPM repeats coexist with manual fuel messages', () {
    session((async, container, repository) {
      final controller = container.read(droneCanGeneratorProvider.notifier);
      controller.start();
      final second = controller.addMessage();
      controller.editValue('ecu_index', '1');
      controller.editInterval('1000');
      controller.start();
      controller.addMessage();
      controller.selectTemplate(DroneCanMessageTemplate.fuel);
      controller.sendOnce();
      controller.sendOnce();
      async.elapse(const Duration(seconds: 1));
      final rpm = repository.messages
          .where((message) => message.id == 20120)
          .map((message) => StorkEngineRpm.fromPayload(message.payload))
          .toList();
      expect(rpm.where((message) => message.ecuIndex == 0).length, 3);
      expect(rpm.where((message) => message.ecuIndex == 1).length, 2);
      expect(
        repository.messages.where((message) => message.id == 1129).length,
        2,
      );
      expect(container.read(droneCanGeneratorProvider).runningCount, 2);
      expect(container.read(droneCanGeneratorProvider).selected.running, false);
      expect(async.periodicTimerCount, 2);
      controller.selectMessage(second);
      controller.stop();
      async.elapse(const Duration(seconds: 1));
      expect(container.read(droneCanGeneratorProvider).runningCount, 1);
      expect(
        repository.messages
            .where((message) => message.id == 20120)
            .map((message) => StorkEngineRpm.fromPayload(message.payload))
            .where((message) => message.ecuIndex == 1)
            .length,
        2,
      );
      controller.stopAll();
      final count = repository.messages.length;
      async.elapse(const Duration(seconds: 2));
      expect(repository.messages.length, count);
    });
  });

  test('applying a draft changes only its own active stream', () {
    session((async, container, repository) {
      final controller = container.read(droneCanGeneratorProvider.notifier);
      controller.start();
      controller.addMessage();
      controller.editValue('ecu_index', '1');
      controller.start();
      controller.selectMessage(1);
      controller.editValue('engine_speed_rpm', '3000');
      controller.applyValues();
      controller.selectMessage(2);
      controller.editValue('engine_speed_rpm', '4000');
      async.elapse(const Duration(milliseconds: 500));
      final last = repository.messages
          .skip(2)
          .map((message) => StorkEngineRpm.fromPayload(message.payload))
          .toList();
      expect(last.first.engineSpeedRpm, 3000);
      expect(last.last.engineSpeedRpm, 2500);
      expect(last.last.ecuIndex, 1);
      controller.removeMessage(1);
      expect(async.periodicTimerCount, 1);
      async.elapse(const Duration(milliseconds: 500));
      expect(
        StorkEngineRpm.fromPayload(repository.messages.last.payload).ecuIndex,
        1,
      );
      controller.removeMessage(2); // Keep at least one editable message.
      expect(container.read(droneCanGeneratorProvider).messages.length, 1);
    });
  });

  test('failure of one stream leaves other repeats running', () {
    session((async, container, repository) {
      final controller = container.read(droneCanGeneratorProvider.notifier);
      controller.start();
      controller.addMessage();
      controller.selectTemplate(DroneCanMessageTemplate.airspeed);
      controller.start();
      repository.failingTypeIds.add(20120);
      async.elapse(const Duration(seconds: 1));
      final state = container.read(droneCanGeneratorProvider);
      expect(state.messages.first.running, false);
      expect(state.messages.last.running, true);
      expect(state.runningCount, 1);
      expect(state.notice, DroneCanGeneratorStopReason.failed);
      expect(
        repository.messages.where((message) => message.id == 1021).length,
        3,
      );
      expect(async.periodicTimerCount, 1);
      controller.dismissNotice();
      expect(container.read(droneCanGeneratorProvider).notice, null);
      expect(async.periodicTimerCount, 1);
    });
  });

  for (final background in [false, true]) {
    test('all streams stop on ${background ? 'background' : 'disconnect'}', () {
      session((async, container, repository) {
        final controller = container.read(droneCanGeneratorProvider.notifier);
        controller.start();
        controller.addMessage();
        controller.selectTemplate(DroneCanMessageTemplate.airspeed);
        controller.start();
        if (background) {
          controller.didChangeAppLifecycleState(AppLifecycleState.hidden);
          controller.didChangeAppLifecycleState(AppLifecycleState.resumed);
        } else {
          repository.updateConnection(const DroneCanGeneratorConnection());
          async.flushMicrotasks();
          repository.updateConnection(
            const DroneCanGeneratorConnection(nodeId: 42),
          );
          async.flushMicrotasks();
        }
        expect(container.read(droneCanGeneratorProvider).runningCount, 0);
        expect(async.periodicTimerCount, 0);
        async.elapse(const Duration(seconds: 5));
        expect(repository.messages.length, 2);
      });
    });
  }
  test(
    'reselecting the current template preserves drafts and send statistics',
    () {
      session((async, container, repository) {
        final controller = container.read(droneCanGeneratorProvider.notifier);
        controller.editValue('engine_speed_rpm', '3210');
        controller.editInterval('1000');
        controller.sendOnce();
        final before = container.read(droneCanGeneratorProvider).selected;
        controller.selectTemplate(DroneCanMessageTemplate.engineRpm);
        final after = container.read(droneCanGeneratorProvider).selected;
        expect(after, before);
        controller.start();
        controller.selectTemplate(DroneCanMessageTemplate.engineRpm);
        async.elapse(const Duration(seconds: 1));
        expect(repository.messages.length, 3);
        expect(
          StorkEngineRpm.fromPayload(repository.messages.last.payload)
              .engineSpeedRpm,
          3210,
        );
        controller.stop();
      });
    },
  );
}
