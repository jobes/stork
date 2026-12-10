import 'package:fake_async/fake_async.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stork/features/dronecan_devices/presentation/providers/dronecan_messages_provider.dart';
import 'package:stork/features/dronecan_devices/domain/models/dronecan_message_log.dart';

import '../../helpers/fake_dronecan_messages_repository.dart';

void main() {
  test('throttles updates, stop skips arrivals, start clears history and preserves filters', () {
    fakeAsync((async) {
      final repo = FakeDroneCanMessagesRepository();
      final container = ProviderContainer(
        overrides: [
          droneCanMessagesRepositoryProvider.overrideWith((ref) => repo),
        ],
      );
      var paints = 0;
      final listener = container.listen(
        droneCanMessagesProvider,
        (_, _) => paints++,
      );
      final controller = container.read(droneCanMessagesProvider.notifier);
      for (var i = 0; i < 100; i++) {
        repo.changes.add(messageTestTransfer());
      }
      async.flushMicrotasks();
      expect(controller.log.entries.length, 100);
      expect(paints, 0);
      async.elapse(const Duration(milliseconds: 200));
      expect(paints, 1);
      controller.toggle();
      repo.changes.add(messageTestTransfer());
      async.flushMicrotasks();
      expect(controller.log.entries.length, 100);
      controller.filter(const DroneCanMessageFilter(source: '7'));
      controller.log.discarded = 50;
      controller.toggle();
      expect(controller.log.entries, isEmpty);
      expect(controller.log.retainedBytes, 0);
      expect(controller.log.discarded, 0);
      expect(controller.log.filter.source, '7');
      expect(controller.log.paused, isFalse);
      listener.close();
      async.flushMicrotasks();
      repo.changes.add(messageTestTransfer());
      async.flushMicrotasks();
      expect(controller.log.entries.length, 1);
      expect(
        container.read(droneCanMessagesProvider.notifier),
        same(controller),
      );
      container.dispose();
      repo.changes.close();
      async.flushMicrotasks();
      expect(async.periodicTimerCount, 0);
      expect(repo.changes.hasListener, isFalse);
    });
  });
}
