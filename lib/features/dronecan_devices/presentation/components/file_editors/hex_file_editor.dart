import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';
import 'package:stork/l10n/app_localizations.dart';

import '../../../data/services/file_document.dart';
import '../../../data/services/file_editor_limits.dart';
import 'editor_dialogs.dart';
import 'editor_chrome.dart';

Uint8List parseHexBytes(String text) {
  final value = text.replaceAll(RegExp(r'\s+'), '');
  if (value.isEmpty ||
      value.length.isOdd ||
      !RegExp(r'^[0-9a-fA-F]+$').hasMatch(value)) {
    throw const FormatException('Invalid hex bytes');
  }
  return Uint8List.fromList(
    List.generate(
      value.length ~/ 2,
      (i) => int.parse(value.substring(i * 2, i * 2 + 2), radix: 16),
    ),
  );
}

/// Finds the next match after [selected], wrapping match offsets but never data.
/// KMP bounds the work to O(data.length + needle.length).
int? findHexBytes(Uint8List data, Uint8List needle, int selected) {
  if (needle.isEmpty || needle.length > data.length) return null;
  final prefix = List<int>.filled(needle.length, 0);
  for (var i = 1, matched = 0; i < needle.length; i++) {
    while (matched > 0 && needle[i] != needle[matched]) {
      matched = prefix[matched - 1];
    }
    if (needle[i] == needle[matched]) matched++;
    prefix[i] = matched;
  }
  final start = (selected + 1) % data.length;
  int? wrapped;
  for (var i = 0, matched = 0; i < data.length; i++) {
    while (matched > 0 && data[i] != needle[matched]) {
      matched = prefix[matched - 1];
    }
    if (data[i] == needle[matched]) matched++;
    if (matched == needle.length) {
      final at = i + 1 - needle.length;
      if (at >= start) return at;
      wrapped ??= at;
      matched = prefix[matched - 1];
    }
  }
  return wrapped;
}

class HexFileEditor extends StatefulWidget {
  const HexFileEditor({
    super.key,
    required this.document,
    this.enabled = true,
    this.header,
  });
  final FileDocument document;
  final bool enabled;
  final Widget? header;
  @override
  State<HexFileEditor> createState() => _HexFileEditorState();
}

class _HexFileEditorState extends State<HexFileEditor> {
  static const _offsetWidth = 88.0;
  static const _byteWidth = 28.0;
  static const _asciiWidth = 9.0;
  final _horizontal = ScrollController();
  final _vertical = ScrollController();
  final _headingKey = GlobalKey();
  @override
  void dispose() {
    _horizontal.dispose();
    _vertical.dispose();
    super.dispose();
  }

  void _reveal(int offset) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (_vertical.hasClients) {
        final box =
            _headingKey.currentContext?.findRenderObject() as RenderBox?;
        final top =
            (box?.size.height ?? 0) + (offset ~/ 16) * EditorMetrics.rowHeight;
        final position = _vertical.position;
        var target = _vertical.offset;
        if (top < target) {
          target = top;
        } else if (top + EditorMetrics.rowHeight >
            target + position.viewportDimension) {
          target = top + EditorMetrics.rowHeight - position.viewportDimension;
        }
        _vertical.jumpTo(target.clamp(0, position.maxScrollExtent));
      }
      if (_horizontal.hasClients) {
        final left = _offsetWidth + (offset % 16) * _byteWidth;
        final position = _horizontal.position;
        var target = _horizontal.offset;
        if (left < target) {
          target = left;
        } else if (left + _byteWidth > target + position.viewportDimension) {
          target = left + _byteWidth - position.viewportDimension;
        }
        _horizontal.jumpTo(target.clamp(0, position.maxScrollExtent));
      }
    });
    WidgetsBinding.instance.ensureVisualUpdate();
  }

  int _selected = 0;
  String _hex(int n, [int width = 2]) =>
      n.toRadixString(16).padLeft(width, '0').toUpperCase();
  Future<void> _edit(int offset, {bool insert = false}) async {
    final l = AppLocalizations.of(context)!;
    final bytes = widget.document.bytes;
    final value = await fileInputDialog(
      context,
      title: insert ? l.filesInsert : '${l.filesValue} @ 0x${_hex(offset, 8)}',
      initial: !insert && offset < bytes.length ? _hex(bytes[offset]) : '',
      hint: l.filesHexValue,
      validate: (text) {
        try {
          final data = parseHexBytes(text);
          if (insert) checkFileEditorSize(bytes.length + data.length);
          if (!insert && data.length > bytes.length - offset) {
            return l.filesInvalidOffset;
          }
        } on FileEditorLimitException {
          return l.filesLimit;
        } on FormatException {
          return l.filesInvalidHex;
        }
        return null;
      },
    );
    if (value == null || !mounted) return;
    final data = parseHexBytes(value);
    widget.document.edit(offset, insert ? 0 : data.length, data);
    setState(() {
      _selected = offset;
      _reveal(offset);
    });
  }

  Future<void> _go() async {
    final l = AppLocalizations.of(context)!;
    int? parse(String s) => s.startsWith('0x')
        ? int.tryParse(s.substring(2), radix: 16)
        : int.tryParse(s);
    final value = await fileInputDialog(
      context,
      title: l.filesGo,
      initial: '0x${_hex(_selected)}',
      validate: (s) {
        final n = parse(s);
        return n == null || n < 0 || n > widget.document.bytes.length
            ? l.filesInvalidOffset
            : null;
      },
    );
    if (value == null || !mounted) return;
    setState(() {
      _selected = parse(value)!;
      _reveal(_selected);
    });
  }

  Future<void> _find() async {
    final l = AppLocalizations.of(context)!;
    final value = await fileInputDialog(
      context,
      title: l.filesFind,
      hint: l.filesHexValue,
      validate: (s) {
        try {
          parseHexBytes(s);
          return null;
        } on FormatException {
          return l.filesInvalidHex;
        }
      },
    );
    if (value == null || !mounted) return;
    final needle = parseHexBytes(value);
    final data = widget.document.bytes;
    final at = findHexBytes(data, needle, _selected);
    if (at != null) {
      setState(() {
        _selected = at;
        _reveal(at);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final bytes = widget.document.bytes;
    _selected = _selected.clamp(0, bytes.length);
    const gridWidth = _offsetWidth + 16 * _byteWidth + 16 + 16 * _asciiWidth;
    const style = TextStyle(fontFamily: 'monospace', fontSize: 13);
    final colors = Theme.of(context).colorScheme;
    Widget cell(
      Widget child,
      double width, {
      bool heading = false,
      bool selected = false,
    }) => SizedBox(
      width: width,
      height: EditorMetrics.rowHeight,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: heading
              ? colors.surfaceContainerHighest
              : selected
              ? colors.primaryContainer.withValues(alpha: .35)
              : colors.surface,
          border: selected
              ? Border.all(color: colors.primary)
              : Border(
                  right: BorderSide(color: colors.outlineVariant),
                  bottom: BorderSide(color: colors.outlineVariant),
                ),
        ),
        child: Center(child: child),
      ),
    );
    return EditorCanvas(
      horizontal: _horizontal,
      vertical: _vertical,
      contentWidth: gridWidth,
      keyPrefix: 'hex-sheet',
      sliversBuilder: (context, viewport) => [
        SliverToBoxAdapter(
          child: Column(
            key: _headingKey,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: viewport.width,
                child: Column(
                  children: [
                    if (widget.header != null) widget.header!,
                    EditorToolbar(
                      leading: Text('0x${_hex(_selected, 8)}', style: style),
                      actions: [
                        EditorToolButton(
                          icon: Icons.my_location,
                          label: l.filesGo,
                          onPressed: _go,
                        ),
                        EditorToolButton(
                          icon: Icons.search,
                          label: l.filesFind,
                          onPressed: _find,
                        ),
                        EditorToolButton(
                          icon: Icons.edit_outlined,
                          label: '${l.filesValue} @ 0x${_hex(_selected, 8)}',
                          onPressed: widget.enabled && _selected < bytes.length
                              ? () => _edit(_selected)
                              : null,
                        ),
                        EditorToolButton(
                          icon: Icons.add,
                          label: l.filesInsert,
                          onPressed: widget.enabled
                              ? () => _edit(_selected, insert: true)
                              : null,
                        ),
                        EditorToolButton(
                          icon: Icons.delete_outline,
                          label: l.delete,
                          onPressed: widget.enabled && _selected < bytes.length
                              ? () => widget.document.edit(_selected, 1, [])
                              : null,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Row(
                children: [
                  cell(
                    Text('Offset', style: style),
                    _offsetWidth,
                    heading: true,
                  ),
                  for (var i = 0; i < 16; i++)
                    cell(
                      Text(_hex(i), style: style),
                      _byteWidth,
                      heading: true,
                    ),
                  const SizedBox(width: 16),
                  cell(
                    Text('ASCII', style: style),
                    16 * _asciiWidth,
                    heading: true,
                  ),
                ],
              ),
            ],
          ),
        ),
        SliverFixedExtentList(
          itemExtent: EditorMetrics.rowHeight,
          delegate: SliverChildBuilderDelegate((context, row) {
            final start = row * 16;
            return Row(
              key: ValueKey('hex-row-$row'),
              children: [
                cell(
                  Text(
                    _hex(start, 8),
                    style: style.copyWith(color: colors.onSurfaceVariant),
                  ),
                  _offsetWidth,
                  heading: true,
                ),
                for (var i = 0; i < 16; i++)
                  cell(
                    start + i < bytes.length
                        ? GestureDetector(
                            key: ValueKey('hex-byte-${start + i}'),
                            behavior: HitTestBehavior.opaque,
                            onTap: () => setState(() => _selected = start + i),
                            onDoubleTap: widget.enabled
                                ? () => _edit(start + i)
                                : null,
                            child: SizedBox.expand(
                              child: Center(
                                child: Text(
                                  _hex(bytes[start + i]),
                                  style: style,
                                ),
                              ),
                            ),
                          )
                        : const SizedBox.shrink(),
                    _byteWidth,
                    selected:
                        _selected == start + i && start + i < bytes.length,
                  ),
                const SizedBox(width: 16),
                for (var i = 0; i < 16; i++)
                  SizedBox(
                    width: _asciiWidth,
                    height: EditorMetrics.rowHeight,
                    child: start + i >= bytes.length
                        ? null
                        : GestureDetector(
                            behavior: HitTestBehavior.opaque,
                            onTap: () => setState(() => _selected = start + i),
                            child: ColoredBox(
                              color: _selected == start + i
                                  ? colors.primaryContainer.withValues(
                                      alpha: .35,
                                    )
                                  : colors.surface,
                              child: Center(
                                child: Text(
                                  bytes[start + i] >= 32 &&
                                          bytes[start + i] <= 126
                                      ? String.fromCharCode(bytes[start + i])
                                      : '.',
                                  style: style,
                                ),
                              ),
                            ),
                          ),
                  ),
              ],
            );
          }, childCount: (bytes.length + 15) ~/ 16),
        ),
        const SliverToBoxAdapter(child: SizedBox(height: 32)),
      ],
    );
  }
}
