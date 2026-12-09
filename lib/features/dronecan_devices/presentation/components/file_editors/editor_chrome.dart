import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

/// Shared spacing and interaction surfaces for text, hex and table editors.
abstract final class EditorMetrics {
  static const rowHeight = 44.0;
  static const cellWidth = 144.0;
  static const gutterWidth = 44.0;
  static const mono = TextStyle(
    fontFamily: 'monospace',
    fontSize: 14,
    height: 1.2,
  );

  static ButtonStyle? actionStyle(
    BuildContext context, {
    bool selected = false,
  }) => selected
      ? TextButton.styleFrom(
          foregroundColor: Theme.of(context).colorScheme.primary,
          backgroundColor: Theme.of(context).colorScheme.primaryContainer,
        )
      : null;

  static InputDecoration input(BuildContext context, String hint) =>
      InputDecoration(hintText: hint);
}

class EditorToolButton extends StatelessWidget {
  const EditorToolButton({
    super.key,
    required this.icon,
    required this.label,
    this.onPressed,
    this.showLabel = false,
    this.selected = false,
  });
  final IconData icon;
  final String label;
  final VoidCallback? onPressed;
  final bool showLabel;
  final bool selected;
  @override
  Widget build(BuildContext context) => showLabel
      ? Tooltip(
          message: label,
          child: TextButton.icon(
            style: EditorMetrics.actionStyle(context, selected: selected),
            onPressed: onPressed,
            icon: Icon(icon),
            label: Text(label),
          ),
        )
      : IconButton(
          tooltip: label,
          isSelected: selected,
          onPressed: onPressed,
          icon: Icon(icon),
        );
}

class EditorToolbar extends StatelessWidget {
  const EditorToolbar({
    super.key,
    required this.leading,
    required this.actions,
  });
  final Widget leading;
  final List<Widget> actions;
  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      border: Border(
        bottom: BorderSide(color: Theme.of(context).colorScheme.outlineVariant),
      ),
    ),
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
      child: Row(
        children: [
          Expanded(
            child: DefaultTextStyle(
              style: Theme.of(context).textTheme.bodySmall!.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
              child: leading,
            ),
          ),
          ...actions,
        ],
      ),
    ),
  );
}

class EditorTabs extends StatelessWidget {
  const EditorTabs({
    super.key,
    required this.labels,
    required this.selected,
    this.onSelected,
  });
  final List<String> labels;
  final int selected;
  final ValueChanged<int>? onSelected;
  @override
  Widget build(BuildContext context) => Row(
    children: [
      for (var i = 0; i < labels.length; i++)
        Expanded(
          child: Semantics(
            selected: selected == i,
            button: true,
            child: InkWell(
              onTap: onSelected == null ? null : () => onSelected!(i),
              child: Container(
                height: 40,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      width: selected == i ? 2 : 1,
                      color: selected == i
                          ? Theme.of(context).colorScheme.primary
                          : Theme.of(context).colorScheme.outlineVariant,
                    ),
                  ),
                ),
                child: Text(
                  labels[i],
                  style: Theme.of(context).textTheme.labelLarge!.copyWith(
                    color: selected == i
                        ? Theme.of(context).colorScheme.primary
                        : Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
            ),
          ),
        ),
    ],
  );
}

/// A single bidirectional canvas shared by all editor types. Header and actions
/// belong to the same scroll content as the file, with lazy vertical slivers.
class EditorCanvas extends StatelessWidget {
  const EditorCanvas({
    super.key,
    required this.horizontal,
    required this.vertical,
    required this.contentWidth,
    required this.keyPrefix,
    required this.sliversBuilder,
  });
  final ScrollController horizontal;
  final ScrollController vertical;
  final double contentWidth;
  final String keyPrefix;
  final List<Widget> Function(BuildContext, Size) sliversBuilder;
  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) => ColoredBox(
      color: Theme.of(context).colorScheme.surface,
      child: ScrollConfiguration(
        behavior: ScrollConfiguration.of(context).copyWith(
          dragDevices: {
            PointerDeviceKind.touch,
            PointerDeviceKind.stylus,
            PointerDeviceKind.invertedStylus,
            PointerDeviceKind.mouse,
            PointerDeviceKind.trackpad,
          },
        ),
        child: Scrollbar(
          controller: vertical,
          thumbVisibility: true,
          thickness: 3,
          radius: Radius.zero,
          notificationPredicate: (n) => n.metrics.axis == Axis.vertical,
          child: Scrollbar(
            controller: horizontal,
            thumbVisibility: true,
            thickness: 3,
            radius: Radius.zero,
            notificationPredicate: (n) => n.metrics.axis == Axis.horizontal,
            child: SingleChildScrollView(
              key: ValueKey('$keyPrefix-horizontal'),
              controller: horizontal,
              scrollDirection: Axis.horizontal,
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              child: SizedBox(
                width: math.max(constraints.maxWidth, contentWidth),
                height: constraints.maxHeight,
                child: CustomScrollView(
                  key: ValueKey('$keyPrefix-vertical'),
                  controller: vertical,
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                  slivers: sliversBuilder(context, constraints.biggest),
                ),
              ),
            ),
          ),
        ),
      ),
    ),
  );
}

/// Full-height, square spreadsheet input. Validation is visual only, while its
/// explanation remains available to screen readers without changing row height.
class EditorCellInput extends StatelessWidget {
  const EditorCellInput({
    super.key,
    this.fieldKey,
    required this.controller,
    required this.focusNode,
    required this.enabled,
    this.error,
    this.hint,
    this.onTap,
    required this.onChanged,
    required this.onSubmitted,
  });
  final Key? fieldKey;
  final TextEditingController controller;
  final FocusNode focusNode;
  final bool enabled;
  final String? error;
  final String? hint;
  final VoidCallback? onTap;
  final ValueChanged<String> onChanged;
  final ValueChanged<String> onSubmitted;
  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: focusNode,
    builder: (context, _) {
      final colors = Theme.of(context).colorScheme;
      final border = error != null
          ? colors.error
          : focusNode.hasFocus
          ? colors.primary
          : Colors.transparent;
      return Semantics(
        hint: error,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: !enabled
              ? null
              : () {
                  final alreadyFocused = focusNode.hasFocus;
                  focusNode.requestFocus();
                  // Android can hide the keyboard without removing focus.
                  // The field's normal tap handler is bypassed to allow panning.
                  if (alreadyFocused) {
                    unawaited(
                      SystemChannels.textInput.invokeMethod<void>(
                        'TextInput.show',
                      ),
                    );
                  }
                  controller.selection = TextSelection(
                    baseOffset: 0,
                    extentOffset: controller.text.length,
                  );
                  onTap?.call();
                },
          child: IgnorePointer(
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: error == null
                    ? Colors.transparent
                    : colors.errorContainer.withValues(alpha: .65),
                border: Border.all(color: border, width: 1),
              ),
              child: TextField(
                key: fieldKey,
                controller: controller,
                focusNode: focusNode,
                readOnly: !enabled,
                style: EditorMetrics.mono,
                textAlign: TextAlign.right,
                textAlignVertical: TextAlignVertical.center,
                cursorHeight: 18,
                autocorrect: false,
                enableSuggestions: false,
                textInputAction: TextInputAction.next,
                decoration: InputDecoration(
                  hintText: hint,
                  isDense: true,
                  isCollapsed: false,
                  filled: false,
                  constraints: const BoxConstraints.tightFor(
                    height: EditorMetrics.rowHeight,
                  ),
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: math.max(
                      0,
                      (EditorMetrics.rowHeight -
                              math.max(
                                18,
                                MediaQuery.textScalerOf(context).scale(14) *
                                    1.2,
                              )) /
                          2,
                    ),
                  ),
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  disabledBorder: InputBorder.none,
                  errorBorder: InputBorder.none,
                  focusedErrorBorder: InputBorder.none,
                ),
                onChanged: onChanged,
                onEditingComplete: () {},
                onSubmitted: onSubmitted,
              ),
            ),
          ),
        ),
      );
    },
  );
}
