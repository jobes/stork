import 'dart:async';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:stork/features/dronecan_devices/data/services/remote_file_client.dart';
import 'package:stork/features/dronecan_devices/presentation/models/file_editor_document.dart';
import 'package:stork/features/dronecan_devices/presentation/providers/dronecan_files_provider.dart';

import '../../helpers/fake_dronecan_files_transport.dart';

void main() {
  test(
    'save rejects missing, clean, readonly and incomplete documents',
    () async {
      final transport = FilesTransport();
      final controller = DroneCanFilesController(
        RemoteFileClient(transport, 42),
      );
      addTearDown(controller.dispose);
      await controller.save();
      final doc = FileEditorDocument('config.txt', Uint8List.fromList([1]));
      controller.setDocument(doc);
      await controller.save();
      doc.edit(0, 1, [2]);
      controller.writable = false;
      await controller.save();
      controller.writable = true;
      doc.npyDrafts.setCell(0, 'bad');
      await controller.save();
      doc.npyDrafts.clear();
      doc.npyDrafts.setRowValue(0, 'pending');
      await controller.save();
      expect(controller.canSave, isFalse);
      expect(transport.calls, isEmpty);
      expect(doc.needsFullWrite, isFalse);
      expect(controller.notice, isNull);
      expect(controller.error, isNull);
      doc.npyDrafts.clear();
      expect(controller.canSave, isTrue);
      await controller.save();
      expect(transport.files['config.txt'], [2]);
      expect(controller.canSave, isFalse);
      expect(doc.dirty, isFalse);
    },
  );

  test('save is ignored during another operation and after disposal', () async {
    final transport = FilesTransport();
    final controller = DroneCanFilesController(RemoteFileClient(transport, 42));
    controller.setDocument(
      FileEditorDocument('new.txt', Uint8List(0), isNew: true),
    );
    final gate = Completer<void>();
    final running = controller.run(() => gate.future);
    expect(controller.canSave, isFalse);
    await controller.save();
    expect(transport.calls, isEmpty);
    gate.complete();
    await running;
    expect(controller.canSave, isTrue);
    await controller.save();
    expect(transport.files['new.txt'], isEmpty);
    final count = transport.calls.length;
    controller.dispose();
    expect(controller.canSave, isFalse);
    await controller.save();
    expect(transport.calls.length, count);
  });
}
