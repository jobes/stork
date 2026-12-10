import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';
import 'package:stork/l10n/app_localizations.dart';

import 'editor_dialogs.dart';
import '../../../data/services/npy_array.dart';
import '../../../data/services/file_editor_limits.dart';

Future<Uint8List?> newNpyDialog(BuildContext context) => showDialog<Uint8List>(
  context: context,
  builder: (_) => const _NewNpyDialog(),
);

class _ColumnInput {
  final name = TextEditingController();
  String type = 'float32';
  void dispose() => name.dispose();
}

class _NewNpyDialog extends StatefulWidget {
  const _NewNpyDialog();
  @override
  State<_NewNpyDialog> createState() => _NewNpyDialogState();
}

class _NewNpyDialogState extends State<_NewNpyDialog> {
  final _count = TextEditingController(text: '4');
  final _columns = List.generate(4, (_) => _ColumnInput());
  String? _error;
  int? _number() {
    final text = _count.text.trim();
    final n = int.tryParse(text);
    return RegExp(r'^\d+$').hasMatch(text) && n != null && n >= 1 && n <= 256
        ? n
        : null;
  }

  void _resize() {
    final number = _number();
    setState(() {
      if (number == null) return;
      while (_columns.length < number) {
        _columns.add(_ColumnInput());
      }
      // Keep controllers alive until the dialog closes so a focused removed
      // input is detached before its controller is disposed.
    });
  }

  @override
  void dispose() {
    _count.dispose();
    for (final column in _columns) {
      column.dispose();
    }
    super.dispose();
  }

  void _create() {
    final l = AppLocalizations.of(context)!;
    final number = _number();
    if (number == null) {
      setState(() => _error = l.filesNpyInvalidColumns);
      return;
    }
    _resize();
    final columns = [
      for (var i = 0; i < number; i++)
        NpyColumn(
          _columns[i].name.text.trim().isEmpty
              ? 'column_${i + 1}'
              : _columns[i].name.text.trim(),
          _columns[i].type,
        ),
    ];
    if (columns.map((c) => c.name).toSet().length != number ||
        columns.any((c) => c.name.contains('\u0000'))) {
      setState(() => _error = l.filesNpyColumnNamesInvalid);
      return;
    }
    try {
      final array = NpyArray.createTable(columns, maxBytes: maxFileEditorBytes);
      Navigator.pop(context, array.bytes);
    } on RangeError {
      setState(() => _error = l.filesLimit);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final number = _number() ?? 0;
    return FileEditorDialog(
      title: l.filesNewNpy,
      icon: Icons.table_chart_outlined,
      maxWidth: 560,
      content: SizedBox(
        width: 520,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextField(
                controller: _count,
                keyboardType: TextInputType.number,
                autofocus: true,
                onChanged: (_) => _resize(),
                decoration: InputDecoration(
                  labelText: l.filesNpyColumns,
                  helperText: l.filesNpyColumnsHint,
                  helperMaxLines: 3,
                ),
              ),
              const SizedBox(height: 12),
              for (var i = 0; i < number; i++)
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: TextField(
                          key: ValueKey('npy-column-name-$i'),
                          controller: _columns[i].name,
                          autocorrect: false,
                          decoration: InputDecoration(
                            labelText: '${l.filesNpyColumnName} ${i + 1}',
                            hintText: 'column_${i + 1}',
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      SizedBox(
                        width: 130,
                        child: DropdownButtonFormField<String>(
                          key: ValueKey('npy-column-type-$i'),
                          isExpanded: true,
                          initialValue: _columns[i].type,
                          decoration: InputDecoration(
                            labelText: l.filesNpyType,
                          ),
                          items: [
                            for (final type in NpyArray.creationTypes.keys)
                              DropdownMenuItem(value: type, child: Text(type)),
                          ],
                          onChanged: (type) =>
                              setState(() => _columns[i].type = type!),
                        ),
                      ),
                    ],
                  ),
                ),
              if (_error != null)
                Text(
                  _error!,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
              const SizedBox(height: 8),
              Text(l.filesNpyCreateHint),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l.cancel),
        ),
        FilledButton(onPressed: _create, child: Text(l.create)),
      ],
    );
  }
}
