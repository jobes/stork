import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as p;
import 'package:stork/core/native/dronecan/file_management.dart';
import 'package:stork/core/services/cannelloni_service_io.dart';
import 'package:stork/l10n/app_localizations.dart';

import '../../data/services/local_file_workspace.dart';
import '../models/file_editor_document.dart';
import '../providers/dronecan_files_provider.dart';
import '../utils/file_error_messages.dart';
import '../../data/services/remote_file_client.dart';
import '../../domain/models/dronecan_node.dart';
import '../components/file_editors/editor_dialogs.dart';
import '../components/file_editors/editor_chrome.dart';
import '../components/file_editors/hex_file_editor.dart';
import '../components/file_editors/npy_file_editor.dart';
import '../components/file_editors/new_npy_dialog.dart';
import '../components/file_editors/text_file_editor.dart';

/// Remote files and local editing workspace for one DroneCAN node.
class DroneCanFilesPage extends ConsumerStatefulWidget {
  const DroneCanFilesPage({super.key, required this.node});
  final DroneCanNode node;
  @override
  ConsumerState<DroneCanFilesPage> createState() => _DroneCanFilesPageState();
}

class _DroneCanFilesPageState extends ConsumerState<DroneCanFilesPage> {
  final _path = TextEditingController();
  late final DroneCanFilesController _files;
  final _localFiles = const LocalFileWorkspace();
  String _displayedDirectory = '';
  bool _allowPop = false;
  bool _leaving = false;

  AppLocalizations get l => AppLocalizations.of(context)!;
  List<RemoteFileEntry> get _entries => _files.entries;
  String get _directory => _files.directory;
  FileEditorDocument? get _document => _files.document;
  bool get _writable => _files.writable;
  bool get _busy => _files.busy;
  bool get _dirty => _files.dirty;
  bool get _cancelled => _files.cancelled;
  int get _editor => _files.editor;
  String? get _message {
    final notice = switch (_files.notice) {
      FileOperationNotice.saved => l.filesSaved,
      FileOperationNotice.cancelled => l.filesCancelled,
      FileOperationNotice.partial => l.filesPartial,
      null => null,
    };
    final error = _files.error;
    if (error == null) return notice;
    return [?notice, fileErrorMessage(error, l)].join('\n');
  }

  @override
  void initState() {
    super.initState();
    _files = ref.read(droneCanFilesProvider(widget.node.nodeId));
    _files.addListener(_filesChanged);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) unawaited(_browse(''));
    });
  }

  void _filesChanged() {
    if (!mounted) return;
    if (_displayedDirectory != _directory) {
      _displayedDirectory = _directory;
      _path.text = _directory;
    }
    setState(() {});
  }

  @override
  void dispose() {
    _files.removeListener(_filesChanged);
    _path.dispose();
    super.dispose();
  }

  Future<void> _run(Future<void> Function() work) => _files.run(work);
  Future<T> _prompt<T>(Future<T> Function() action) => _files.prompt(action);

  Future<bool> _discard() async =>
      !_dirty ||
      await fileConfirm(
        context,
        l.filesDiscard,
        l.filesDiscardBody,
        l.filesDiscardAction,
      );
  Future<void> _back(bool narrow) async {
    if (_busy || _leaving || !await _discard() || !mounted) return;
    if (narrow && _document != null) {
      setState(() {
        _files.setDocument(null);
        _files.clearNotice();
      });
      return;
    }
    setState(() {
      _allowPop = true;
      _leaving = true;
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) Navigator.of(context).pop();
    });
  }

  Future<void> _browse(String path) {
    if (_busy) return Future.value();
    _path.text = path;
    _displayedDirectory = path;
    return _files.browse(path);
  }

  Future<void> _open(String path, {RemoteFileEntry? entry}) async {
    if (_busy || !await _discard() || !mounted) return;
    await _files.open(path, entry: entry);
  }

  Future<String?> _askPath(String initial, {bool? npy}) => fileInputDialog(
    context,
    title: l.filesPath,
    initial: initial,
    validate: (s) {
      try {
        if (s.isEmpty || s.endsWith('/')) return l.filesPath;
        if (npy == true && !s.toLowerCase().endsWith('.npy')) {
          return l.filesNpyExtension;
        }
        if (npy == false && !s.toLowerCase().endsWith('.txt')) {
          return l.filesTxtExtension;
        }
        filePathPayload(s);
      } on ArgumentError {
        return l.filesInvalidPath;
      }
      return null;
    },
  );
  String _childPath(String name) => _directory.isEmpty
      ? name
      : '${_directory.endsWith('/') ? _directory : '$_directory/'}$name';
  Future<bool> _mayReplace(String path) async {
    try {
      final entry = await _files.info(path);
      if (_cancelled) throw const FileTransferCancelled();
      // Missing metadata does not establish that the path is unused.
      if (entry?.isDirectory ?? false) throw const FileServiceException(21);
      if (entry != null && (!entry.writable || !entry.readable)) {
        throw const FileServiceException(13);
      }
      if (!mounted) return false;
      return await _prompt(
        () => fileConfirm(
          context,
          l.filesNew,
          '$path\n\n${entry == null ? l.filesMayOverwrite : l.filesOverwrite}',
          l.filesUpload,
        ),
      );
    } on FileServiceException catch (e) {
      if (e.code == 2) return true;
      rethrow;
    }
  }

  Future<void> _new({bool import = false, bool npy = false}) async {
    if (_busy || !await _discard() || !mounted) return;
    await _run(() async {
      Uint8List bytes = Uint8List(0);
      var name = npy ? 'new.npy' : 'new.txt';
      if (import) {
        final file = await _prompt(_localFiles.pick);
        if (file == null || !mounted) return;
        bytes = file.bytes;
        name = file.name;
      }
      if (!mounted || _cancelled) return;
      final path = await _prompt(
        () => _askPath(_childPath(name), npy: import ? null : npy),
      );
      if (path == null || !mounted) return;
      if (!import && npy) {
        final created = await _prompt(() => newNpyDialog(context));
        if (created == null || !mounted || _cancelled) return;
        bytes = created;
      }
      if (!await _mayReplace(path) || !mounted) return;
      _files.setDocument(FileEditorDocument(path, bytes, isNew: true));
    });
  }

  Future<void> _delete(RemoteFileEntry entry) async {
    if (_busy) return;
    final docPath = _document?.path;
    final affectsDocument =
        docPath != null &&
        (docPath == entry.path ||
            (entry.isDirectory && docPath.startsWith('${entry.path}/')));
    if (affectsDocument && !await _discard()) return;
    if (!mounted ||
        !await fileConfirm(
          context,
          l.delete,
          '${entry.path}\n\n${l.filesDeleteBody}',
          l.delete,
        ) ||
        !mounted) {
      return;
    }
    await _files.delete(entry, affectsDocument: affectsDocument);
  }

  Future<void> _export() => _run(() async {
    final doc = _document!;
    await _prompt(() => _localFiles.export(doc.path, doc.bytes));
  });

  Future<void> _save() => _files.save(mayReplace: _mayReplace);

  Widget _browser(bool connected) => Column(
    children: [
      Padding(
        padding: const EdgeInsets.all(8),
        child: Row(
          children: [
            IconButton(
              tooltip: '..',
              icon: const Icon(Icons.arrow_upward),
              onPressed:
                  !_busy &&
                      connected &&
                      _directory.isNotEmpty &&
                      _directory != '/'
                  ? () {
                      final parent = p.posix.dirname(_directory);
                      unawaited(_browse(parent == '.' ? '' : parent));
                    }
                  : null,
            ),
            Expanded(
              child: TextField(
                controller: _path,
                enabled: !_busy,
                decoration: InputDecoration(
                  labelText: l.filesPath,
                  hintText: '/',
                  isDense: true,
                ),
                onSubmitted: connected ? (s) => unawaited(_open(s)) : null,
              ),
            ),
            IconButton(
              tooltip: l.filesOpen,
              onPressed: !_busy && connected ? () => _open(_path.text) : null,
              icon: const Icon(Icons.arrow_forward),
            ),
          ],
        ),
      ),
      Wrap(
        spacing: 4,
        children: [
          IconButton(
            tooltip: l.filesRefresh,
            onPressed: !_busy && connected ? () => _browse(_directory) : null,
            icon: const Icon(Icons.refresh),
          ),
          PopupMenuButton<bool>(
            enabled: !_busy && connected,
            tooltip: l.filesNew,
            onSelected: (npy) => _new(npy: npy),
            itemBuilder: (_) => [
              const PopupMenuItem(value: false, child: Text('TXT')),
              const PopupMenuItem(value: true, child: Text('NPY')),
            ],
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.note_add_outlined),
                  const SizedBox(width: 8),
                  Text(l.filesNew),
                  const Icon(Icons.arrow_drop_down),
                ],
              ),
            ),
          ),
          IconButton(
            tooltip: l.filesImport,
            onPressed: !_busy && connected ? () => _new(import: true) : null,
            icon: const Icon(Icons.file_upload_outlined),
          ),
        ],
      ),
      const Divider(height: 1),
      Expanded(
        child: _entries.isEmpty
            ? Center(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(l.filesEmpty),
                ),
              )
            : ListView.builder(
                itemCount: _entries.length,
                itemBuilder: (context, index) {
                  final entry = _entries[index];
                  return ListTile(
                    selected: _document?.path == entry.path,
                    leading: Icon(
                      entry.isDirectory
                          ? Icons.folder_outlined
                          : Icons.description_outlined,
                    ),
                    title: Text(entry.name, overflow: TextOverflow.ellipsis),
                    subtitle: Text(
                      '${entry.isDirectory
                          ? '/'
                          : entry.size != null
                          ? '${entry.size} ${l.filesBinarySize}'
                          : '—'}${entry.readable ? ' R' : ''}${entry.writable ? ' W' : ''}',
                    ),
                    onTap: !_busy && connected
                        ? () => entry.isDirectory
                              ? _browse(entry.path)
                              : _open(entry.path, entry: entry)
                        : null,
                    trailing: IconButton(
                      tooltip: l.delete,
                      onPressed: !_busy && connected && entry.writable
                          ? () => _delete(entry)
                          : null,
                      icon: const Icon(Icons.delete_outline),
                    ),
                  );
                },
              ),
      ),
    ],
  );

  Widget _workspace(bool connected) {
    final doc = _document;
    if (doc == null) return Center(child: Text(l.filesSelect));
    final enabled = !_busy && _writable;
    final colors = Theme.of(context).colorScheme;
    final header = Column(
      key: const ValueKey('file-editor-header'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 12, 12, 4),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                doc.path,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.titleSmall,
              ),
              const SizedBox(height: 2),
              Text(
                '${doc.bytes.length} ${l.filesBinarySize} · ${!_writable
                    ? l.filesReadOnly
                    : doc.dirty
                    ? l.filesModified
                    : l.filesReady}',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodySmall!
                    .copyWith(color: colors.onSurfaceVariant),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  EditorToolButton(
                    icon: Icons.undo,
                    label: l.undo,
                    onPressed: enabled && doc.canUndo ? doc.undo : null,
                  ),
                  EditorToolButton(
                    icon: Icons.redo,
                    label: l.filesRedo,
                    onPressed: enabled && doc.canRedo ? doc.redo : null,
                  ),
                  EditorToolButton(
                    icon: Icons.file_download_outlined,
                    label: l.filesExport,
                    onPressed: !_busy && !doc.npyDrafts.hasChanges
                        ? _export
                        : null,
                  ),
                  Expanded(
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: FilledButton.icon(
                        onPressed: connected && _files.canSave ? _save : null,
                        icon: const Icon(Icons.save_outlined),
                        label: Text(
                          l.filesUpload,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        EditorTabs(
          labels: [l.filesText, l.filesHex, l.filesNpy],
          selected: _editor,
          onSelected: !_busy && !doc.npyDrafts.hasChanges
              ? (i) => _files.editor = i
              : null,
        ),
      ],
    );
    return CallbackShortcuts(
      bindings: {
        const SingleActivator(LogicalKeyboardKey.keyS, control: true): () {
          if (connected && _files.canSave) {
            unawaited(_save());
          }
        },
      },
      child: switch (_editor) {
        0 => TextFileEditor(
          key: ObjectKey(doc),
          document: doc,
          enabled: enabled,
          header: header,
        ),
        1 => HexFileEditor(
          key: ObjectKey(doc),
          document: doc,
          enabled: enabled,
          header: header,
        ),
        _ => NpyFileEditor(
          key: ObjectKey(doc),
          document: doc,
          enabled: enabled,
          header: header,
        ),
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final connected = ref.watch(cannelloniServiceProvider);
    ref.watch(droneCanFilesProvider(widget.node.nodeId));
    final narrow = MediaQuery.sizeOf(context).width < 900;
    return PopScope(
      canPop:
          _allowPop || (!_busy && !_dirty && (!narrow || _document == null)),
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) unawaited(_back(narrow));
      },
      child: Scaffold(
        appBar: AppBar(
          leading: BackButton(onPressed: () => _back(narrow)),
          title: Text(
            '${l.filesTitle} · ${widget.node.name ?? widget.node.nodeId} (${widget.node.nodeId})',
          ),
        ),
        body: Column(
          children: [
            if (_busy && !_files.prompting) ...[
              LinearProgressIndicator(
                value: _files.total > 0
                    ? (_files.completed / _files.total).clamp(0, 1)
                    : null,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    '${_files.completed}${_files.total > 0 ? ' / ${_files.total}' : ''} ${l.filesBinarySize}',
                  ),
                  TextButton(
                    onPressed: () => _files.cancel(),
                    child: Text(l.cancel),
                  ),
                ],
              ),
            ],
            if (_message != null)
              Container(
                width: double.infinity,
                color: (_files.error != null)
                    ? Theme.of(context).colorScheme.errorContainer
                    : Theme.of(context).colorScheme.secondaryContainer,
                padding: const EdgeInsets.all(8),
                child: SelectableText(_message!),
              ),
            Expanded(
              child: narrow
                  ? (_document == null
                        ? _browser(connected)
                        : _workspace(connected))
                  : Row(
                      children: [
                        SizedBox(width: 320, child: _browser(connected)),
                        const VerticalDivider(width: 1),
                        Expanded(child: _workspace(connected)),
                      ],
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
