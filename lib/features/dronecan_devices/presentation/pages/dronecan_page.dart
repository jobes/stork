import 'package:material_ui/material_ui.dart';

import '../../../../l10n/app_localizations.dart';
import '../components/dronecan_generator_content.dart';
import 'dronecan_overview_page.dart';
import 'dronecan_graphs_page.dart';
import 'dronecan_messages_page.dart';

enum DroneCanSection { overview, generator, graphs, messages }

/// Bus-level tools opened from Instruments and connection settings.
class DroneCanPage extends StatelessWidget {
  const DroneCanPage({
    super.key,
    this.initialSection = DroneCanSection.overview,
  });

  final DroneCanSection initialSection;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return DefaultTabController(
      length: DroneCanSection.values.length,
      initialIndex: initialSection.index,
      child: Scaffold(
        appBar: AppBar(
          title: Text(l10n.dronecanTitle),
          bottom: TabBar(
            isScrollable: true,
            tabAlignment: TabAlignment.start,
            tabs: [
              Tab(text: l10n.dronecanTabOverview),
              Tab(text: l10n.dronecanTabGenerator),
              Tab(text: l10n.dronecanTabGraphs),
              Tab(text: l10n.dronecanTabMessages),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            DroneCanOverviewPage(),
            DroneCanGeneratorContent(),
            DroneCanGraphsPage(),
            DroneCanMessagesPage(),
          ],
        ),
      ),
    );
  }
}
