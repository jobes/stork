import 'package:material_ui/material_ui.dart';

import '../../features/map/presentation/components/dialogs/base_details_dialog.dart';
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
        builder: (dialogContext) => BaseDetailsDialog(
          titleText: isBackgroundRequest
              ? l10n.backgroundLocation
              : l10n.locationAccess,
          showCloseButton: false,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('${l10n.locationAccessDisclosure}\n\n$details'),
              const SizedBox(height: 16),
              OverflowBar(
                alignment: MainAxisAlignment.end,
                spacing: 8,
                children: [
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
            ],
          ),
        ),
      ) ??
      false;
}
