import 'dart:convert';
import 'dart:typed_data';
import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:stork/l10n/app_localizations.dart';

import '../../models/file_editor_document.dart';
import '../../../data/services/file_editor_limits.dart';
import '../../utils/bounded_text_replacement.dart';
import 'editor_chrome.dart';

class TextFileEditor extends StatefulWidget {
  const TextFileEditor({
    super.key,
    required this.document,
    this.enabled = true,
    this.header,
  });
  final FileEditorDocument document;
  final bool enabled;
  final Widget? header;
  @override
  State<TextFileEditor> createState() => _TextFileEditorState();
}

class _TextFileEditorState extends State<TextFileEditor> {
  final _text = TextEditingController();
  final _find = TextEditingController();
  final _replace = TextEditingController();
  final _vertical = ScrollController();
  final _horizontal = ScrollController();
  final _headingKey = GlobalKey();
  final _textFocus = FocusNode();
  bool _searchOpen = false;
  bool _valid = true;
  bool _bom = false;
  bool _wrap = false;
  String _eol = '\n';
  double _textLayoutWidth = 1;
  // EditableText reserves trailing space for its caret inside the padded field.
  static const _caretSpace = 4.0;
  static const _style = TextStyle(
    fontFamily: 'monospace',
    fontSize: 14,
    height: 20 / 14,
  );

  TextStyle get _editorStyle =>
      Theme.of(context).textTheme.bodyLarge!.merge(_style);

  TextPainter _textPainter() => TextPainter(
    text: TextSpan(text: _text.text, style: _editorStyle),
    textDirection: Directionality.of(context),
    textScaler: MediaQuery.textScalerOf(context),
  );

  @override
  void initState() {
    super.initState();
    _sync();
  }

  @override
  void didUpdateWidget(covariant TextFileEditor oldWidget) {
    super.didUpdateWidget(oldWidget);
    _sync();
  }

  void _sync() {
    try {
      final bytes = widget.document.bytes;
      _bom =
          bytes.length >= 3 &&
          bytes[0] == 0xEF &&
          bytes[1] == 0xBB &&
          bytes[2] == 0xBF;
      // Dart's UTF-8 decoder consumes the leading BOM itself.
      final source = utf8.decode(bytes);
      // Preserve a uniform CRLF convention on new lines. Mixed files retain
      // their existing characters verbatim rather than normalizing the file.
      _eol = widget.document.textLineEndingFor(source);
      final display = _eol == '\r\n' ? source.replaceAll('\r\n', '\n') : source;
      if (_text.text != display) {
        final selection = _text.selection;
        _text.value = TextEditingValue(
          text: display,
          selection: TextSelection.collapsed(
            offset: selection.baseOffset.clamp(0, display.length),
          ),
        );
      }
      _valid = true;
    } on FormatException {
      _valid = false;
    }
  }

  void _changed(String value) {
    if (!_valid || !widget.enabled) return;
    final content = _eol == '\r\n'
        ? value.replaceAll('\r\n', '\n').replaceAll('\n', '\r\n')
        : value;
    try {
      widget.document.replace(
        Uint8List.fromList(utf8.encode('${_bom ? '\uFEFF' : ''}$content')),
      );
    } on FileEditorLimitException {
      setState(_sync);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context)!.filesLimit)),
      );
    }
  }

  void _next() {
    if (_find.text.isEmpty) return;
    final start = _text.selection.isValid ? _text.selection.end : 0;
    var at = _text.text.indexOf(_find.text, start);
    if (at < 0) at = _text.text.indexOf(_find.text);
    if (at >= 0) {
      _text.selection = TextSelection(
        baseOffset: at,
        extentOffset: at + _find.text.length,
      );
      // Bring the matching line into view for long documents.
      final painter = _textPainter()..layout(maxWidth: _textLayoutWidth);
      final matchTop = painter
          .getOffsetForCaret(TextPosition(offset: at), Rect.zero)
          .dy;
      painter.dispose();
      _textFocus.requestFocus();
      if (_vertical.hasClients) {
        final heading =
            _headingKey.currentContext?.findRenderObject() as RenderBox?;
        _vertical.jumpTo(
          ((heading?.size.height ?? 0) + 8 + matchTop).clamp(
            0,
            _vertical.position.maxScrollExtent,
          ),
        );
      }
    }
  }

  void _replaceAll() {
    if (_find.text.isEmpty) return;
    try {
      final next = boundedTextReplacement(
        _text.text,
        _find.text,
        _replace.text,
        bom: _bom,
        crlf: _eol == '\r\n',
      );
      _text.text = next;
      _changed(next);
    } on FileEditorLimitException {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context)!.filesLimit)),
      );
    }
  }

  @override
  void dispose() {
    for (final c in [_text, _find, _replace]) {
      c.dispose();
    }
    _vertical.dispose();
    _horizontal.dispose();
    _textFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final lines = _text.text.split('\n');
    return LayoutBuilder(
      builder: (context, constraints) {
        final painter = _textPainter()..layout();
        final textScaler = MediaQuery.textScalerOf(context);
        final gutterStyle = DefaultTextStyle.of(context).style.copyWith(
          fontFamily: 'monospace',
          fontSize: 12,
          // Both font sizes share the actual text line height, including
          // nonlinear accessibility scaling.
          height: painter.preferredLineHeight / textScaler.scale(12),
          color: Theme.of(context).colorScheme.onSurfaceVariant,
        );
        final gutterPainter = TextPainter(
          text: TextSpan(text: '${lines.length}', style: gutterStyle),
          textDirection: Directionality.of(context),
          textScaler: textScaler,
        )..layout();
        final gutterWidth = _wrap
            ? 0.0
            : math.max(
                EditorMetrics.gutterWidth,
                gutterPainter.width.ceilToDouble() + 16,
              );
        gutterPainter.dispose();
        final contentWidth = _wrap
            ? constraints.maxWidth
            : math.max(
                constraints.maxWidth,
                gutterWidth + painter.width.ceilToDouble() + 16 + _caretSpace,
              );
        final fieldWidth = math.max(1.0, contentWidth - gutterWidth);
        _textLayoutWidth = math.max(1, fieldWidth - 16 - _caretSpace);
        painter.layout(maxWidth: _textLayoutWidth);
        final textHeight = painter.height.ceilToDouble() + 16;
        painter.dispose();
        return EditorCanvas(
          horizontal: _horizontal,
          vertical: _vertical,
          contentWidth: contentWidth,
          keyPrefix: 'text-sheet',
          sliversBuilder: (context, viewport) {
            final height = math.max(
              math.max(240.0, viewport.height - 200),
              textHeight,
            );
            return [
              SliverToBoxAdapter(
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: SizedBox(
                    width: viewport.width,
                    child: Column(
                      key: _headingKey,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        if (widget.header != null) widget.header!,
                        EditorToolbar(
                          leading: Text(
                            'UTF-8${_bom ? ' BOM' : ''} · ${_eol == '\r\n' ? 'CRLF' : 'LF'}',
                          ),
                          actions: [
                            EditorToolButton(
                              icon: Icons.wrap_text,
                              label: l.filesWrap,
                              selected: _wrap,
                              onPressed: () => setState(() => _wrap = !_wrap),
                            ),
                            EditorToolButton(
                              icon: Icons.search,
                              label: l.filesFind,
                              selected: _searchOpen,
                              onPressed: () =>
                                  setState(() => _searchOpen = !_searchOpen),
                            ),
                          ],
                        ),
                        if (_searchOpen)
                          Padding(
                            padding: const EdgeInsets.all(12),
                            child: Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              crossAxisAlignment: WrapCrossAlignment.center,
                              children: [
                                SizedBox(
                                  width: 144,
                                  child: TextField(
                                    controller: _find,
                                    autofocus: true,
                                    decoration: EditorMetrics.input(
                                      context,
                                      l.filesFind,
                                    ),
                                    onSubmitted: (_) => _next(),
                                  ),
                                ),
                                SizedBox(
                                  width: 144,
                                  child: TextField(
                                    controller: _replace,
                                    decoration: EditorMetrics.input(
                                      context,
                                      l.filesReplace,
                                    ),
                                  ),
                                ),
                                EditorToolButton(
                                  icon: Icons.navigate_next,
                                  label: l.filesNext,
                                  onPressed: _next,
                                ),
                                EditorToolButton(
                                  icon: Icons.find_replace,
                                  label: l.filesReplaceAll,
                                  showLabel: true,
                                  onPressed: widget.enabled && _valid
                                      ? _replaceAll
                                      : null,
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
              if (!_valid)
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Text(l.filesInvalidText),
                  ),
                )
              else
                SliverToBoxAdapter(
                  child: SizedBox(
                    height: height,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (!_wrap)
                          Container(
                            width: gutterWidth,
                            height: height,
                            padding: const EdgeInsets.only(top: 8, right: 8),
                            decoration: BoxDecoration(
                              color: Theme.of(context)
                                  .colorScheme
                                  .surfaceContainerHighest,
                              border: Border(
                                right: BorderSide(
                                  color: Theme.of(context)
                                      .colorScheme
                                      .outlineVariant,
                                ),
                              ),
                            ),
                            child: Text(
                              List.generate(
                                lines.length,
                                (i) => '${i + 1}',
                              ).join('\n'),
                              textAlign: TextAlign.right,
                              style: gutterStyle,
                            ),
                          ),
                        SizedBox(
                          width: fieldWidth,
                          height: height,
                          child: TextField(
                            key: const ValueKey('text-content'),
                            controller: _text,
                            focusNode: _textFocus,
                            readOnly: !widget.enabled,
                            expands: true,
                            minLines: null,
                            maxLines: null,
                            scrollPhysics: const NeverScrollableScrollPhysics(),
                            style: _editorStyle,
                            autocorrect: false,
                            enableSuggestions: false,
                            smartDashesType: SmartDashesType.disabled,
                            smartQuotesType: SmartQuotesType.disabled,
                            decoration: const InputDecoration(
                              filled: false,
                              border: InputBorder.none,
                              enabledBorder: InputBorder.none,
                              focusedBorder: InputBorder.none,
                              disabledBorder: InputBorder.none,
                              contentPadding: EdgeInsets.all(8),
                            ),
                            onChanged: _changed,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ];
          },
        );
      },
    );
  }
}
