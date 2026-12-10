import 'package:material_ui/material_ui.dart';
import 'package:stork/l10n/app_localizations.dart';
import 'package:stork/features/map/presentation/components/dialogs/base_details_dialog.dart';

Future<String?> fileInputDialog(
  BuildContext context, {
  required String title,
  String initial = '',
  String? hint,
  bool multiline = false,
  String? Function(String)? validate,
}) => showDialog<String>(
  context: context,
  builder: (_) => _InputDialog(
    title: title,
    initial: initial,
    hint: hint,
    multiline: multiline,
    validate: validate,
  ),
);

class _InputDialog extends StatefulWidget {
  const _InputDialog({
    required this.title,
    required this.initial,
    this.hint,
    this.multiline = false,
    this.validate,
  });
  final String title;
  final String initial;
  final String? hint;
  final bool multiline;
  final String? Function(String)? validate;
  @override
  State<_InputDialog> createState() => _InputDialogState();
}

class _InputDialogState extends State<_InputDialog> {
  late final _controller = TextEditingController(text: widget.initial);
  String? _error;
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    final error = widget.validate?.call(_controller.text);
    if (error != null) {
      setState(() => _error = error);
      return;
    }
    Navigator.pop(context, _controller.text);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    return FileEditorDialog(
      title: widget.title,
      icon: Icons.edit_outlined,
      maxWidth: 480,
      content: SizedBox(
        width: double.infinity,
        child: TextField(
          controller: _controller,
          autofocus: true,
          minLines: widget.multiline ? 4 : 1,
          maxLines: widget.multiline ? 10 : 1,
          autocorrect: false,
          enableSuggestions: false,
          decoration: InputDecoration(hintText: widget.hint, errorText: _error),
          onSubmitted: widget.multiline ? null : (_) => _submit(),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l.cancel),
        ),
        FilledButton(onPressed: _submit, child: Text(l.save)),
      ],
    );
  }
}

Future<bool> fileConfirm(
  BuildContext context,
  String title,
  String body,
  String action,
) async =>
    await showDialog<bool>(
      context: context,
      builder: (context) => FileEditorDialog(
        title: title,
        icon: Icons.warning_amber_outlined,
        content: Text(body),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(AppLocalizations.of(context)!.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(action),
          ),
        ],
      ),
    ) ??
    false;

/// File forms use the same draggable shell and action layout as node settings.
class FileEditorDialog extends StatelessWidget {
  const FileEditorDialog({
    super.key,
    required this.title,
    required this.icon,
    required this.content,
    required this.actions,
    this.maxWidth = 450,
  });

  final String title;
  final IconData icon;
  final Widget content;
  final List<Widget> actions;
  final double maxWidth;

  @override
  Widget build(BuildContext context) => BaseDetailsDialog(
    titleText: title,
    icon: icon,
    maxWidth: maxWidth,
    showCloseButton: false,
    child: Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        content,
        const SizedBox(height: 18),
        Wrap(
          alignment: WrapAlignment.end,
          spacing: 8,
          runSpacing: 8,
          children: actions,
        ),
      ],
    ),
  );
}
