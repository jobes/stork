import 'dart:io';
import 'dart:typed_data';

import 'package:file_selector/file_selector.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import 'file_editor_limits.dart';

class ImportedWorkspaceFile {
  const ImportedWorkspaceFile(this.name, this.bytes);
  final String name;
  final Uint8List bytes;
}

/// Android sharing and Linux file dialogs, independent of the file manager UI.
class LocalFileWorkspace {
  const LocalFileWorkspace();

  Future<ImportedWorkspaceFile?> pick() async {
    final file = await openFile();
    if (file == null) return null;
    if (await file.length() > maxFileEditorBytes) {
      throw const FileEditorLimitException();
    }
    final bytes = await file.readAsBytes();
    if (bytes.length > maxFileEditorBytes) {
      throw const FileEditorLimitException();
    }
    return ImportedWorkspaceFile(file.name, bytes);
  }

  Future<void> export(String path, Uint8List bytes) async {
    final name = p.posix.basename(path);
    if (Platform.isAndroid) {
      final directory = await getTemporaryDirectory();
      final file = File(
        p.join(
          directory.path,
          'dronecan-export-${DateTime.now().microsecondsSinceEpoch}',
          name,
        ),
      );
      await file.parent.create(recursive: true);
      await file.writeAsBytes(bytes, flush: true);
      await SharePlus.instance.share(ShareParams(files: [XFile(file.path)]));
    } else {
      final location = await getSaveLocation(suggestedName: name);
      if (location != null) {
        await XFile.fromData(bytes, name: name).saveTo(location.path);
      }
    }
  }
}
