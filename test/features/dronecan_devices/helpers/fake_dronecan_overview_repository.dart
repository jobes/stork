import 'package:stork/core/models/cannelloni_traffic_statistics.dart';
import 'package:stork/features/dronecan_devices/domain/models/dronecan_overview.dart';
import 'package:stork/features/dronecan_devices/domain/repositories/dronecan_overview_repository.dart';

class FakeDroneCanOverviewRepository implements DroneCanOverviewRepository {
  FakeDroneCanOverviewRepository({DroneCanOverview? value})
    : current =
          value ??
          DroneCanOverview(
            connected: true,
            gatewayName: 'Test gateway',
            gatewayIp: '192.0.2.1',
            gatewayPort: 2000,
            localPort: 30101,
            nodeId: 42,
            sentBytesPerSecond: 1536,
            receivedBytesPerSecond: 8192,
            traffic: CannelloniTrafficStatistics(
              sentPackets: 17,
              receivedPackets: 29,
              invalidPackets: 3,
              sendErrors: 1,
              socketErrors: 2,
              sentBytes: 2048,
              receivedBytes: 8192,
              startedAt: DateTime(2026, 12, 6, 12),
              lastReceivedAt: DateTime(2026, 12, 6, 12, 1),
            ),
          );

  DroneCanOverview current;
  int reads = 0;

  @override
  DroneCanOverview read() {
    reads++;
    return current;
  }
}
