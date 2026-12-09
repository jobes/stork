import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stork/l10n/app_localizations.dart';

import '../../models/file_editor_document.dart';
import '../../../data/services/npy_array.dart';
import 'editor_chrome.dart';
import '../../utils/file_error_messages.dart';

/// Valid values update the local binary document immediately. Partial/invalid
/// input stays visible and blocks upload until corrected or undone.
class NpyValueCell extends StatefulWidget {
  const NpyValueCell({
    super.key,
    required this.document,
    required this.array,
    required this.indices,
    required this.enabled,
    required this.onSelected,
    this.onSubmitted,
    this.onFocusNode,
    this.onNext,
    this.onPrevious,
  });
  final FileEditorDocument document;
  final NpyArray array;
  final List<int> indices;
  final bool enabled;
  final VoidCallback onSelected;
  final VoidCallback? onSubmitted;
  final VoidCallback? onNext;
  final VoidCallback? onPrevious;
  final void Function(FocusNode, bool)? onFocusNode;
  @override
  State<NpyValueCell> createState() => _NpyValueCellState();
}

class _NpyValueCellState extends State<NpyValueCell> {
  late final _controller = TextEditingController();
  late final _focus = FocusNode()..addListener(_focused);
  String _lastValue = '';
  String _startedValue = '';
  Uint8List? _startedBytes;
  String? _error;
  int get _offset => widget.array.offsetOf(widget.indices);
  @override
  void initState() {
    super.initState();
    widget.onFocusNode?.call(_focus, true);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _sync();
  }

  void _sync() {
    final value = widget.array.valueAt(widget.indices);
    final draft = widget.document.npyDrafts.cellAt(_offset);
    if (value != _lastValue || (_error != null && draft == null)) {
      _controller.text = draft ?? value;
      _lastValue = value;
    }
    _error = null;
    if (draft != null) {
      try {
        widget.array.encodeCell(widget.indices, draft);
      } on FormatException catch (e) {
        _error = fileErrorMessage(e, AppLocalizations.of(context)!);
      }
    }
  }

  @override
  void didUpdateWidget(covariant NpyValueCell oldWidget) {
    super.didUpdateWidget(oldWidget);
    _sync();
  }

  void _focused() {
    if (!_focus.hasFocus) return;
    _startedValue = widget.array.valueAt(widget.indices);
    final size = widget.array.cellType(widget.indices).itemSize;
    // Keep an independent byte snapshot: formatting NaN loses its payload.
    _startedBytes = widget.document.bytes.sublist(_offset, _offset + size);
    _controller.selection = TextSelection(
      baseOffset: 0,
      extentOffset: _controller.text.length,
    );
    widget.onSelected();
  }

  void _changed(String value) {
    if (!widget.enabled) return;
    try {
      final bytes = widget.array.encodeCell(widget.indices, value);
      setState(() => _error = null);
      widget.document.npyDrafts.setCell(_offset, null);
      widget.document.edit(_offset, bytes.length, bytes);
      _lastValue = NpyArray.parse(widget.document.bytes)
          .valueAt(widget.indices);
    } on FormatException catch (e) {
      setState(
        () => _error = fileErrorMessage(e, AppLocalizations.of(context)!),
      );
      widget.document.npyDrafts.setCell(_offset, value);
    }
  }

  @override
  void dispose() {
    widget.onFocusNode?.call(_focus, false);
    _controller.dispose();
    _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => CallbackShortcuts(
    bindings: {
      const SingleActivator(LogicalKeyboardKey.tab): () {
        if (widget.onNext != null) {
          widget.onNext!();
        } else {
          FocusScope.of(context).nextFocus();
        }
      },
      const SingleActivator(LogicalKeyboardKey.tab, shift: true): () {
        if (widget.onPrevious != null) {
          widget.onPrevious!();
        } else {
          FocusScope.of(context).previousFocus();
        }
      },
      const SingleActivator(LogicalKeyboardKey.escape): () {
        final bytes = _startedBytes;
        if (!widget.enabled || bytes == null) return;
        _controller.text = _startedValue;
        setState(() => _error = null);
        widget.document.npyDrafts.setCell(_offset, null);
        widget.document.edit(_offset, bytes.length, bytes);
        _lastValue = _startedValue;
        _focus.unfocus();
      },
    },
    child: Semantics(
      label:
          '${AppLocalizations.of(context)!.filesCell} [${widget.indices.join(', ')}]',
      child: EditorCellInput(
        controller: _controller,
        focusNode: _focus,
        enabled: widget.enabled,
        error: _error,
        onTap: widget.onSelected,
        onChanged: _changed,
        onSubmitted: (_) {
          if (_error != null) return;
          if (widget.onSubmitted != null) {
            widget.onSubmitted!();
          } else {
            FocusScope.of(context).focusInDirection(TraversalDirection.down);
          }
        },
      ),
    ),
  );
}
