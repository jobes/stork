import 'package:material_ui/material_ui.dart';

import '../../l10n/app_localizations.dart';

Future<bool> showLocationAccessDisclosure(
  BuildContext context, {
  String? backgroundOptionLabel,
}) async {
  final l10n = AppLocalizations.of(context)!;
  final isBackgroundRequest = backgroundOptionLabel != null;
  final option = backgroundOptionLabel == ''
      ? l10n.backgroundLocationAllowAllTheTime
      : backgroundOptionLabel;
  final details = option == null
      ? l10n.locationAccessForegroundInstructions
      : l10n.locationAccessBackgroundInstructions(option);

  return await showDialog<bool>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          scrollable: true,
          title: Text(
            isBackgroundRequest ? l10n.backgroundLocation : l10n.locationAccess,
          ),
          content: Text('${l10n.locationAccessDisclosure}\n\n$details'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: Text(l10n.cancel),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: Text(
                isBackgroundRequest
                    ? l10n.locationAccessOpenSettings
                    : l10n.locationAccessContinue,
              ),
            ),
          ],
        ),
      ) ??
      false;
}
