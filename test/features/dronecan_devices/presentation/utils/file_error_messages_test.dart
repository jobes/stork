import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:stork/core/native/dronecan/file_management.dart';
import 'package:stork/features/dronecan_devices/data/services/npy_array.dart';
import 'package:stork/features/dronecan_devices/data/services/remote_file_client.dart';
import 'package:stork/features/dronecan_devices/presentation/providers/dronecan_files_provider.dart';
import 'package:stork/features/dronecan_devices/presentation/utils/file_error_messages.dart';
import 'package:stork/l10n/app_localizations_sk.dart';

void main() {
  final l = AppLocalizationsSk();
  test('transport and parser failures have Slovak UI messages', () {
    expect(
      fileErrorMessage(const FileServiceException(28), l),
      'Úložisko zariadenia je plné.',
    );
    expect(
      fileErrorMessage(TimeoutException('technical detail'), l),
      'Zariadenie neodpovedalo do 10 sekúnd.',
    );
    expect(fileErrorMessage(const FileEditorLimitException(), l), l.filesLimit);
    expect(
      fileErrorMessage(const FileUploadConflict(), l),
      l.filesUploadConflict,
    );
    expect(
      fileErrorMessage(const FormatException('parser detail'), l),
      'Neplatný alebo nepodporovaný formát súboru.',
    );
    expect(
      fileErrorMessage(StateError('internal detail'), l),
      l.filesErrorFailed,
    );
  });

  test('numeric validation preserves exact integer bounds in Slovak', () {
    final type = NpyArray.create(type: 'uint64', shape: [1]);
    try {
      type.encodeValue('18446744073709551616');
      fail('Expected validation failure');
    } on NpyValueException catch (error) {
      expect(
        fileErrorMessage(error, l),
        'Hodnota musí byť od 0 do 18446744073709551615.',
      );
    }
  });
}
