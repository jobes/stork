import '../../../../core/services/cannelloni_service_io.dart';
import '../../../settings/domain/models/cannelloni_device.dart';
import '../../domain/models/dronecan_overview.dart';
import '../../domain/repositories/dronecan_overview_repository.dart';

class DroneCanOverviewRepositoryImpl implements DroneCanOverviewRepository {
  const DroneCanOverviewRepositoryImpl(this._transport, this._gateway);

  final CannelloniService _transport;
  final CannelloniDevice? _gateway;

  @override
  DroneCanOverview read() => DroneCanOverview(
    connected: _transport.isConnected,
    gatewayName: _gateway?.name,
    gatewayIp: _gateway?.ip,
    gatewayPort: _gateway?.port,
    localPort: _transport.localUdpPort,
    nodeId: _transport.localNodeId,
    traffic: _transport.trafficStatistics,
  );
}
