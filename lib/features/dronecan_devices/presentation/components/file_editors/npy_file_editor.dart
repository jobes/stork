import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stork/l10n/app_localizations.dart';

import '../../models/file_editor_document.dart';
import '../../../data/services/npy_array.dart';
import '../../../data/services/file_editor_limits.dart';
import '../../../data/services/local_file_workspace.dart';
import 'editor_dialogs.dart';
import 'npy_value_cell.dart';
import 'editor_chrome.dart';
import '../../utils/file_error_messages.dart';
import '../../utils/worksheet_text.dart';

/// One scrolling worksheet, including document actions and the sheet footer.
/// Rows and columns outside the viewport are not materialized.
class NpyFileEditor extends StatefulWidget {
  const NpyFileEditor({
    super.key,
    required this.document,
    this.enabled = true,
    this.header,
  });
  final FileEditorDocument document;
  final bool enabled;
  final Widget? header;
  @override
  State<NpyFileEditor> createState() => _NpyFileEditorState();
}

class _NpyFileEditorState extends State<NpyFileEditor> {
  static const _cellWidth = EditorMetrics.cellWidth;
  static const _rowHeight = EditorMetrics.rowHeight;
  static const _gutterWidth = EditorMetrics.gutterWidth;
  final _horizontal = ScrollController();
  final _vertical = ScrollController();
  final _headingKey = GlobalKey();
  final _cellFocus = <(int, int), FocusNode>{};
  final _draft = <TextEditingController>[];
  final _draftFocus = <FocusNode>[];
  final _draftErrors = <int, String>{};
  int _rowAxis = 0;
  int? _columnAxis;
  List<int> _indices = [];
  String _shape = '';
  int? _selectedRow;
  int _selectedColumn = 0;
  int _selectedCellRow = 0;

  @override
  void initState() {
    super.initState();
    _horizontal.addListener(_scrolled);
  }

  void _scrolled() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _horizontal.dispose();
    _vertical.dispose();
    for (final controller in _draft) {
      controller.dispose();
    }
    for (final focus in _draftFocus) {
      focus.dispose();
    }
    super.dispose();
  }

  void _sync(NpyArray a) {
    while (_draft.length < a.fields.length) {
      _draft.add(TextEditingController());
      _draftFocus.add(FocusNode());
    }
    for (var c = 0; c < a.fields.length; c++) {
      final value = widget.document.npyDrafts.rowValueAt(c);
      if (_draft[c].text != value) _draft[c].text = value;
    }
    if (!widget.document.npyDrafts.pendingRow) _draftErrors.clear();
    if (_shape == a.shape.toString()) return;
    _shape = a.shape.toString();
    if (_indices.length != a.shape.length) {
      _indices = List.filled(a.shape.length, 0);
      _rowAxis = math.max(0, a.shape.length - 2);
      _columnAxis = a.shape.length >= 2 ? a.shape.length - 1 : null;
      _selectedRow = null;
    } else {
      for (var i = 0; i < _indices.length; i++) {
        _indices[i] = _indices[i].clamp(0, math.max(0, a.shape[i] - 1));
      }
      if (_selectedRow != null) {
        _selectedRow = _rows(a) == 0
            ? null
            : _selectedRow!.clamp(0, _rows(a) - 1);
      }
    }
    _selectedCellRow = _selectedCellRow.clamp(0, math.max(0, _rows(a) - 1));
    _selectedColumn = _selectedColumn.clamp(0, math.max(0, _columns(a) - 1));
  }

  int _rows(NpyArray a) => a.isStructured
      ? a.shape.single
      : a.shape.isEmpty
      ? 1
      : a.shape[_rowAxis];
  int _columns(NpyArray a) => a.isStructured
      ? a.fields.length
      : _columnAxis == null
      ? 1
      : a.shape[_columnAxis!];
  List<int> _at(NpyArray a, int row, int column) {
    if (a.isStructured) return [row, column];
    final indices = List<int>.of(_indices);
    if (a.shape.isNotEmpty) indices[_rowAxis] = row;
    if (_columnAxis != null) indices[_columnAxis!] = column;
    return indices;
  }

  void _focusAt(NpyArray a, int row, int column, {bool draft = false}) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      void reveal(ScrollController controller, double start, double extent) {
        if (!controller.hasClients) return;
        final position = controller.position;
        var target = controller.offset;
        if (start < target) {
          target = start;
        } else if (start + extent > target + position.viewportDimension) {
          target = start + extent - position.viewportDimension;
        }
        target = target.clamp(0, position.maxScrollExtent);
        if (target != controller.offset) controller.jumpTo(target);
      }

      reveal(_horizontal, _gutterWidth + column * _cellWidth, _cellWidth);
      final box = _headingKey.currentContext?.findRenderObject() as RenderBox?;
      reveal(_vertical, (box?.size.height ?? 0) + row * _rowHeight, _rowHeight);
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        final node = draft ? _draftFocus[column] : _cellFocus[(row, column)];
        node?.requestFocus();
      });
      WidgetsBinding.instance.ensureVisualUpdate();
    });
    WidgetsBinding.instance.ensureVisualUpdate();
  }

  void _draftChanged(int column) {
    setState(() {
      _draftErrors.remove(column);
      _selectedRow = null;
    });
    widget.document.npyDrafts.setRowValue(column, _draft[column].text);
  }

  void _commitDraft(NpyArray a) {
    final values = <Uint8List>[];
    _draftErrors.clear();
    for (var c = 0; c < a.fields.length; c++) {
      try {
        if (_draft[c].text.trim().isEmpty) {
          _draftErrors[c] = AppLocalizations.of(context)!.filesValueRequired;
          continue;
        }
        values.add(a.fields[c].scalar.encodeValue(_draft[c].text));
      } on FormatException catch (e) {
        _draftErrors[c] = fileErrorMessage(e, AppLocalizations.of(context)!);
      }
    }
    if (_draftErrors.isNotEmpty) {
      setState(() {});
      _focusAt(a, _rows(a), _draftErrors.keys.first, draft: true);
      return;
    }
    try {
      final next = a.appendAlongAxis(0, maxBytes: maxFileEditorBytes);
      final row = next.shape.single - 1;
      for (var c = 0; c < values.length; c++) {
        final offset = next.offsetOf([row, c]);
        next.bytes.setRange(offset, offset + values[c].length, values[c]);
      }
      widget.document.npyDrafts.clearRow();
      widget.document.replace(next.bytes);
      setState(() {
        _sync(next);
        _selectedRow = row;
      });
      _focusAt(next, _rows(next), 0, draft: true);
    } on RangeError {
      _limit();
    }
  }

  void _limit() => ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text(AppLocalizations.of(context)!.filesLimit)),
  );

  Future<void> _copy(NpyArray a, int rows, int columns) async {
    final l = AppLocalizations.of(context)!;
    String valueAt(int r, int c) => a.valueAt(_at(a, r, c));
    final text = worksheetText(rows, columns, valueAt);
    if (text != null) {
      await Clipboard.setData(ClipboardData(text: text));
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(l.filesCopied)));
      }
      return;
    }
    if (!await fileConfirm(
          context,
          l.filesCopy,
          l.filesClipboardLimit,
          l.filesExportTable,
        ) ||
        !mounted) {
      return;
    }
    try {
      final csv = worksheetText(
        rows,
        columns,
        valueAt,
        maxBytes: null,
        columnSeparator: ',',
      )!;
      await const LocalFileWorkspace().export(
        '${widget.document.path}.csv',
        Uint8List.fromList(utf8.encode(csv)),
      );
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(fileErrorMessage(error, l))));
      }
    }
  }

  void _resize(NpyArray a, {bool remove = false}) {
    if (a.isStructured && !remove) {
      _commitDraft(a);
      return;
    }
    try {
      final next = remove
          ? a.removeAlongAxis(
              _rowAxis,
              _selectedRow!,
              maxBytes: maxFileEditorBytes,
            )
          : a.appendAlongAxis(_rowAxis, maxBytes: maxFileEditorBytes);
      widget.document.replace(next.bytes);
      setState(() {
        _sync(next);
        if (!remove) _selectedRow = _rows(next) - 1;
      });
      if (!remove && _columns(next) > 0) _focusAt(next, _rows(next) - 1, 0);
    } on RangeError {
      _limit();
    }
  }

  void _submit(NpyArray a, int row, int column) {
    if (!widget.enabled || widget.document.npyDrafts.hasCells) return;
    if (row == _rows(a) - 1 && column == _columns(a) - 1) {
      if (a.isStructured) {
        _focusAt(a, _rows(a), 0, draft: true);
      } else if (a.shape.isNotEmpty) {
        _resize(a);
      }
    } else if (row + 1 < _rows(a)) {
      _focusAt(a, row + 1, column);
    } else if (a.isStructured) {
      _focusAt(a, _rows(a), column, draft: true);
    }
  }

  void _tab(
    NpyArray a,
    int row,
    int column, {
    bool reverse = false,
    bool draft = false,
  }) {
    if (reverse) {
      if (column > 0) {
        _focusAt(a, row, column - 1, draft: draft);
      } else if (row > 0) {
        _focusAt(a, row - 1, _columns(a) - 1);
      } else {
        FocusScope.of(context).previousFocus();
      }
    } else if (column + 1 < _columns(a)) {
      _focusAt(a, row, column + 1, draft: draft);
    } else if (draft) {
      _commitDraft(a);
    } else if (row + 1 < _rows(a)) {
      _focusAt(a, row + 1, 0);
    } else if (a.isStructured) {
      _focusAt(a, _rows(a), 0, draft: true);
    } else {
      FocusScope.of(context).nextFocus();
    }
  }

  Future<void> _position(
    String title,
    int current,
    int length,
    void Function(int) apply,
  ) async {
    final l = AppLocalizations.of(context)!;
    final value = await fileInputDialog(
      context,
      title: title,
      initial: '$current',
      validate: (s) {
        final n = int.tryParse(s);
        return n == null || n < 0 || n >= length ? l.filesInvalidOffset : null;
      },
    );
    if (value != null && mounted) setState(() => apply(int.parse(value)));
  }

  Future<void> _paste(NpyArray a) async {
    final l = AppLocalizations.of(context)!;
    final startRow = _selectedCellRow;
    final startColumn = _selectedColumn;
    String? validate(String text) {
      try {
        final rows = text.replaceAll('\r\n', '\n').trimRight().split('\n');
        final width = rows.first.split('\t').length;
        if (startRow + rows.length > _rows(a) ||
            startColumn + width > _columns(a)) {
          return l.filesOutOfBounds;
        }
        for (var r = 0; r < rows.length; r++) {
          final cells = rows[r].split('\t');
          if (cells.length != width) return l.filesOutOfBounds;
          for (var c = 0; c < cells.length; c++) {
            a.encodeCell(_at(a, startRow + r, startColumn + c), cells[c]);
          }
        }
      } on FormatException catch (e) {
        return fileErrorMessage(e, l);
      }
      return null;
    }

    final text = await fileInputDialog(
      context,
      title: l.filesPaste,
      hint: l.filesPasteHint,
      multiline: true,
      validate: validate,
    );
    if (text == null || !mounted) return;
    final next = Uint8List.fromList(widget.document.bytes);
    final rows = text.replaceAll('\r\n', '\n').trimRight().split('\n');
    for (var r = 0; r < rows.length; r++) {
      final cells = rows[r].split('\t');
      for (var c = 0; c < cells.length; c++) {
        final index = _at(a, startRow + r, startColumn + c);
        final offset = a.offsetOf(index);
        final value = a.encodeCell(index, cells[c]);
        next.setRange(offset, offset + value.length, value);
      }
    }
    widget.document.replace(next);
  }

  String _letter(int column) {
    var result = '';
    for (var n = column + 1; n > 0; n = (n - 1) ~/ 26) {
      result = String.fromCharCode(65 + (n - 1) % 26) + result;
    }
    return result;
  }

  Widget _box(
    BuildContext context,
    Widget child, {
    double width = _cellWidth,
    bool heading = false,
    bool selected = false,
  }) {
    final color = Theme.of(context).colorScheme;
    return SizedBox(
      width: width,
      height: _rowHeight,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: heading
              ? color.surfaceContainerHighest
              : selected
              ? color.primaryContainer.withValues(alpha: .25)
              : color.surface,
          border: Border(
            right: BorderSide(color: color.outlineVariant),
            bottom: BorderSide(color: color.outlineVariant),
          ),
        ),
        child: child,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final NpyArray a;
    try {
      a = NpyArray.parse(widget.document.bytes);
    } on FormatException catch (e) {
      return EditorCanvas(
        horizontal: _horizontal,
        vertical: _vertical,
        contentWidth: 0,
        keyPrefix: 'npy-sheet',
        sliversBuilder: (context, viewport) => [
          SliverToBoxAdapter(
            child: SizedBox(
              width: viewport.width,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (widget.header != null) widget.header!,
                  EditorToolbar(leading: Text(l.filesNpy), actions: const []),
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: Text(fileErrorMessage(e, l)),
                  ),
                ],
              ),
            ),
          ),
        ],
      );
    }
    _sync(a);
    final rows = a.shape.contains(0) ? 0 : _rows(a);
    final columns = _columns(a);
    final invalid = widget.document.npyDrafts.hasCells;
    final pending = widget.document.npyDrafts.pendingRow;
    return EditorCanvas(
      horizontal: _horizontal,
      vertical: _vertical,
      contentWidth: _gutterWidth + columns * _cellWidth,
      keyPrefix: 'npy-sheet',
      sliversBuilder: (context, viewport) {
        final viewportWidth = viewport.width;
        final scrollLeft = _horizontal.hasClients ? _horizontal.offset : 0.0;
        final first = ((scrollLeft - _gutterWidth) / _cellWidth).floor().clamp(
          0,
          columns,
        );
        final last = ((scrollLeft + viewportWidth - _gutterWidth) / _cellWidth)
            .ceil()
            .clamp(first, columns);
        Widget row(Widget gutter, Widget Function(int) cell) => Row(
          children: [
            _box(context, gutter, width: _gutterWidth, heading: true),
            if (first > 0) SizedBox(width: first * _cellWidth),
            for (var c = first; c < last; c++) cell(c),
            if (last < columns) SizedBox(width: (columns - last) * _cellWidth),
          ],
        );
        final toolbar = Column(
          children: [
            EditorToolbar(
              leading: Text(
                a.isStructured
                    ? '${_rows(a)} ${l.filesRowCount} · $columns ${l.filesColumnCount}'
                    : '${a.dtype} · shape (${a.shape.join(', ')})',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              actions: [
                EditorToolButton(
                  icon: Icons.delete_outline,
                  label: l.filesDeleteRow,
                  onPressed:
                      widget.enabled &&
                          !invalid &&
                          !pending &&
                          a.shape.isNotEmpty &&
                          _selectedRow != null &&
                          _rows(a) > 0
                      ? () => _resize(a, remove: true)
                      : null,
                ),
                EditorToolButton(
                  icon: Icons.content_paste,
                  label: l.filesPaste,
                  onPressed: widget.enabled && rows > 0 && !invalid && !pending
                      ? () => _paste(a)
                      : null,
                ),
                EditorToolButton(
                  icon: Icons.copy,
                  label: l.filesCopy,
                  onPressed: rows == 0 || invalid
                      ? null
                      : () => _copy(a, rows, columns),
                ),
              ],
            ),
            if (!a.isStructured && a.shape.length > 2)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Wrap(
                  spacing: 8,
                  children: [
                    DropdownButton<int>(
                      value: _rowAxis,
                      items: [
                        for (var i = 0; i < a.shape.length; i++)
                          DropdownMenuItem(
                            value: i,
                            child: Text('${l.filesRowAxis} $i'),
                          ),
                      ],
                      onChanged: invalid
                          ? null
                          : (v) => setState(() {
                              if (v == _columnAxis) _columnAxis = _rowAxis;
                              _rowAxis = v!;
                              _selectedRow = null;
                              _selectedCellRow = 0;
                              _selectedColumn = 0;
                            }),
                    ),
                    DropdownButton<int>(
                      value: _columnAxis,
                      items: [
                        for (var i = 0; i < a.shape.length; i++)
                          DropdownMenuItem(
                            value: i,
                            child: Text('${l.filesColumnAxis} $i'),
                          ),
                      ],
                      onChanged: invalid
                          ? null
                          : (v) => setState(() {
                              if (v == _rowAxis) _rowAxis = _columnAxis!;
                              _columnAxis = v!;
                              _selectedRow = null;
                              _selectedCellRow = 0;
                              _selectedColumn = 0;
                            }),
                    ),
                    for (var i = 0; i < a.shape.length; i++)
                      if (i != _rowAxis && i != _columnAxis)
                        TextButton(
                          onPressed: rows == 0 || invalid
                              ? null
                              : () => _position(
                                  '${l.filesAxis} $i',
                                  _indices[i],
                                  a.shape[i],
                                  (n) => _indices[i] = n,
                                ),
                          child: Text('${l.filesAxis} $i = ${_indices[i]}'),
                        ),
                  ],
                ),
              ),
          ],
        );
        return [
          SliverToBoxAdapter(
            child: Column(
              key: _headingKey,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: viewportWidth,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      if (widget.header != null) widget.header!,
                      toolbar,
                    ],
                  ),
                ),
                row(
                  const Center(child: Text('#')),
                  (c) => _box(
                    context,
                    Center(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 6),
                        child: Text(
                          a.isStructured
                              ? '${a.fields[c].name}\n${a.fields[c].typeName}'
                              : _letter(c),
                          style: Theme.of(context).textTheme.labelMedium,
                          textAlign: TextAlign.center,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ),
                    heading: true,
                  ),
                ),
              ],
            ),
          ),
          SliverFixedExtentList(
            itemExtent: _rowHeight,
            delegate: SliverChildBuilderDelegate(
              (context, r) => row(
                InkWell(
                  canRequestFocus: false,
                  onTap: widget.enabled
                      ? () => setState(() => _selectedRow = r)
                      : null,
                  child: Center(child: Text('${r + 1}')),
                ),
                (c) => _box(
                  context,
                  NpyValueCell(
                    key: ValueKey('npy-cell-${_at(a, r, c).join(',')}'),
                    document: widget.document,
                    array: a,
                    indices: _at(a, r, c),
                    enabled: widget.enabled,
                    onSelected: () {
                      if (_selectedRow != r ||
                          _selectedCellRow != r ||
                          _selectedColumn != c) {
                        setState(() {
                          _selectedRow = r;
                          _selectedCellRow = r;
                          _selectedColumn = c;
                        });
                      }
                    },
                    onSubmitted: () =>
                        _submit(NpyArray.parse(widget.document.bytes), r, c),
                    onNext: () =>
                        _tab(NpyArray.parse(widget.document.bytes), r, c),
                    onPrevious: () => _tab(
                      NpyArray.parse(widget.document.bytes),
                      r,
                      c,
                      reverse: true,
                    ),
                    onFocusNode: (node, attached) {
                      if (attached) {
                        _cellFocus[(r, c)] = node;
                      } else if (identical(_cellFocus[(r, c)], node)) {
                        _cellFocus.remove((r, c));
                      }
                    },
                  ),
                  selected: _selectedRow == r,
                ),
              ),
              childCount: rows,
            ),
          ),
          if (a.isStructured)
            SliverToBoxAdapter(
              child: row(
                const Center(child: Icon(Icons.add, size: 18)),
                (c) => _box(
                  context,
                  CallbackShortcuts(
                    bindings: {
                      const SingleActivator(LogicalKeyboardKey.tab): () {
                        final current = NpyArray.parse(widget.document.bytes);
                        _tab(current, _rows(current), c, draft: true);
                      },
                      const SingleActivator(
                        LogicalKeyboardKey.tab,
                        shift: true,
                      ): () {
                        final current = NpyArray.parse(widget.document.bytes);
                        _tab(
                          current,
                          _rows(current),
                          c,
                          reverse: true,
                          draft: true,
                        );
                      },
                    },
                    child: EditorCellInput(
                      fieldKey: ValueKey('npy-new-cell-$c'),
                      controller: _draft[c],
                      focusNode: _draftFocus[c],
                      enabled: widget.enabled && !invalid,
                      error: _draftErrors[c],
                      hint: a.fields[c].name,
                      onTap: () => setState(() => _selectedRow = null),
                      onChanged: (_) => _draftChanged(c),
                      onSubmitted: (_) {
                        final current = NpyArray.parse(widget.document.bytes);
                        if (c + 1 < a.fields.length) {
                          _focusAt(current, _rows(current), c + 1, draft: true);
                        } else {
                          _commitDraft(current);
                        }
                      },
                    ),
                  ),
                ),
              ),
            ),
          SliverToBoxAdapter(
            child: Align(
              alignment: Alignment.centerLeft,
              child: SizedBox(
                width: viewportWidth,
                child: Padding(
                  padding: const EdgeInsets.all(8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      EditorToolButton(
                        key: const ValueKey('npy-add-row'),
                        onPressed:
                            widget.enabled && !invalid && a.shape.isNotEmpty
                            ? () =>
                                  _resize(NpyArray.parse(widget.document.bytes))
                            : null,
                        icon: Icons.add,
                        label: l.filesAddRow,
                        showLabel: true,
                      ),
                      const SizedBox(height: 32),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ];
      },
    );
  }
}
