import 'dart:async';
import 'dart:io';

import 'package:stork/core/native/dronecan/file_management.dart';
import 'package:stork/l10n/app_localizations.dart';

import '../../data/services/npy_array.dart';
import '../../data/services/remote_file_client.dart';
import '../providers/dronecan_files_provider.dart' show FileUploadConflict;

String fileErrorMessage(Object error, AppLocalizations l) {
  if (error is FileServiceException) {
    return switch (error.code) {
      2 => l.filesErrorNotFound,
      5 => l.filesErrorIo,
      13 => l.filesErrorAccess,
      21 => l.filesErrorDirectory,
      22 => l.filesInvalidPath,
      27 => l.filesErrorTooLarge,
      28 => l.filesErrorStorageFull,
      38 => l.filesErrorUnsupported,
      _ => l.filesErrorDevice(error.code),
    };
  }
  if (error is NpyValueException) {
    return switch (error.kind) {
      NpyValueError.boolean => l.filesInvalidBoolean,
      NpyValueError.floatingPoint => l.dronecanParameterInvalidNumber,
      NpyValueError.float32Overflow => l.filesFloat32Overflow,
      NpyValueError.integer => l.dronecanParameterInvalidInteger,
      NpyValueError.integerRange => l.filesIntegerRange(error.min!, error.max!),
      NpyValueError.record => l.filesChooseColumn,
    };
  }
  if (error is TimeoutException) return l.filesErrorTimeout;
  if (error is FileEditorLimitException) return l.filesLimit;
  if (error is FileUploadConflict) return l.filesUploadConflict;
  if (error is FileDirectoryLimitException) return l.filesErrorDirectoryLimit;
  if (error is FileSystemException) return l.filesErrorLocal;
  if (error is FormatException) return l.filesInvalidFormat;
  if (error is ArgumentError) return l.filesInvalidPath;
  return l.filesErrorFailed;
}
