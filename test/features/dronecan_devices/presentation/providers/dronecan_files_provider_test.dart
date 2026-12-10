import 'dart:async';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:stork/core/native/dronecan/file_management.dart';
import 'package:stork/features/dronecan_devices/data/services/remote_file_client.dart';
import 'package:stork/features/dronecan_devices/presentation/models/file_editor_document.dart';
import 'package:stork/features/dronecan_devices/presentation/providers/dronecan_files_provider.dart';

import '../../helpers/fake_dronecan_files_transport.dart';

class VerificationFiles extends FilesTransport {
  Object? readError;
  void Function(FileService service, Uint8List payload)? afterRequest;

  @override
  Future<Uint8List> requestFile(
    int node,
    FileService service,
    Uint8List payload,
  ) async {
    if (service == FileService.read && readError != null) throw readError!;
    final response = await super.requestFile(node, service, payload);
    afterRequest?.call(service, payload);
    return response;
  }
}

void main() {
  test(
    'cancellation after finalizer cannot mark an unverified upload saved',
    () async {
      final transport = VerificationFiles();
      final controller = DroneCanFilesController(
        RemoteFileClient(transport, 42),
      );
      addTearDown(controller.dispose);
      final doc = FileEditorDocument(
        'new.txt',
        Uint8List.fromList([9]),
        isNew: true,
      );
      controller.setDocument(doc);
      transport.afterRequest = (service, payload) {
        if (service == FileService.write && payload.length == 6 + payload[5]) {
          controller.cancel();
        }
      };
      await controller.save();
      expect(transport.files['new.txt'], [9]);
      expect(doc.dirty, isTrue);
      expect(doc.needsFullWrite, isTrue);
      expect(controller.notice, FileOperationNotice.partial);
      expect(controller.error, isNull);
    },
  );

  test(
    'read-back clears completed upload progress until verification succeeds',
    () async {
      final transport = VerificationFiles();
      final controller = DroneCanFilesController(
        RemoteFileClient(transport, 42),
      );
      addTearDown(controller.dispose);
      final doc = FileEditorDocument(
        'new.txt',
        Uint8List.fromList([9]),
        isNew: true,
      );
      controller.setDocument(doc);
      var verified = false;
      transport.afterRequest = (service, _) {
        if (service != FileService.read) return;
        expect(controller.busy, isTrue);
        expect(controller.completed, 0);
        expect(controller.total, 0);
        expect(doc.dirty, isTrue);
        expect(controller.notice, isNull);
        verified = true;
      };
      await controller.save();
      expect(verified, isTrue);
      expect(doc.dirty, isFalse);
      expect(controller.notice, FileOperationNotice.saved);
    },
  );

  for (final failure in ['changed', 'missing', 'unreadable', 'cancelled']) {
    test(
      'sparse save with $failure baseline never writes or becomes clean',
      () async {
        final transport = VerificationFiles();
        final controller = DroneCanFilesController(
          RemoteFileClient(transport, 42),
        );
        addTearDown(controller.dispose);
        final original = Uint8List.fromList([1, 2, 3]);
        transport.files['config.txt'] = Uint8List.fromList(original);
        final doc = FileEditorDocument('config.txt', original);
        controller.setDocument(doc);
        doc.edit(0, 1, [9]);
        if (failure == 'changed') transport.files['config.txt']![2] = 8;
        if (failure == 'missing') {
          transport.readError = const FileServiceException(2);
        }
        if (failure == 'unreadable') {
          transport.readError = TimeoutException('read');
        }
        if (failure == 'cancelled') {
          transport.afterRequest = (service, _) {
            if (service == FileService.read) controller.cancel();
          };
        }
        await controller.save();
        expect(
          transport.calls.where((c) => c.$1 == FileService.write),
          isEmpty,
        );
        expect(doc.dirty, isTrue);
        expect(doc.original, original);
        expect(doc.bytes, [9, 2, 3]);
        expect(doc.needsFullWrite, failure != 'cancelled');
        expect(
          controller.notice,
          failure == 'cancelled' ? FileOperationNotice.cancelled : isNull,
        );
        expect(
          controller.error,
          failure == 'cancelled' ? isNull : isA<FileUploadConflict>(),
        );
      },
    );
  }

  for (final fullWrite in [false, true]) {
    for (final unreadable in [false, true]) {
      test(
        'successful finalizer cannot hide failed verification full=$fullWrite unreadable=$unreadable',
        () async {
          final transport = VerificationFiles();
          final controller = DroneCanFilesController(
            RemoteFileClient(transport, 42),
          );
          addTearDown(controller.dispose);
          final original = Uint8List.fromList([1, 2, 3]);
          transport.files['config.txt'] = Uint8List.fromList(original);
          final doc = FileEditorDocument(
            'config.txt',
            original,
            isNew: fullWrite,
          );
          controller.setDocument(doc);
          doc.edit(0, 1, [9]);
          transport.afterRequest = (service, payload) {
            if (service == FileService.write &&
                payload.length == 6 + payload[5]) {
              if (unreadable) {
                transport.readError = TimeoutException('read-back');
              } else {
                transport.files['config.txt']![2] = 8;
              }
            }
          };
          await controller.save();
          expect(controller.error, isA<FileUploadConflict>());
          expect(controller.notice, FileOperationNotice.partial);
          expect(doc.dirty, isTrue);
          expect(doc.needsFullWrite, isTrue);
          expect(doc.original, original);
          transport.afterRequest = null;
          transport.readError = null;
          transport.calls.clear();
          await controller.save(mayReplace: (_) async => true);
          expect(transport.files['config.txt'], [9, 2, 3]);
          expect(transport.calls.map((c) => c.$1), [
            FileService.write,
            FileService.write,
            FileService.read,
          ]);
          expect(controller.notice, FileOperationNotice.saved);
          expect(doc.dirty, isFalse);
          expect(doc.original, [9, 2, 3]);
        },
      );
    }
  }

  for (final outcome in ['decline', 'cancel', 'error']) {
    test(
      'save preflight $outcome sends nothing and preserves patch baseline',
      () async {
        final transport = FilesTransport();
        final controller = DroneCanFilesController(
          RemoteFileClient(transport, 42),
        );
        addTearDown(controller.dispose);
        final doc = FileEditorDocument('config.txt', Uint8List.fromList([1]));
        controller.setDocument(doc);
        doc.edit(0, 1, [2]);
        await controller.save(
          mayReplace: (path) async {
            expect(path, 'config.txt');
            if (outcome == 'error') throw TimeoutException('preflight failed');
            if (outcome == 'cancel') controller.cancel();
            return outcome == 'cancel';
          },
        );
        expect(transport.calls, isEmpty);
        expect(doc.bytes, [2]);
        expect(doc.original, [1]);
        expect(doc.needsFullWrite, isFalse);
        expect(doc.dirty, isTrue);
        expect(
          controller.notice,
          outcome == 'cancel' ? FileOperationNotice.cancelled : isNull,
        );
      },
    );
  }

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
      transport.files['config.txt'] = Uint8List.fromList([1]);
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
