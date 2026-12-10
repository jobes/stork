import '../models/dronecan_graph.dart';

abstract interface class DroneCanGraphRepository {
  /// Null separates connection sessions. Only decoded numeric broadcasts appear.
  Stream<DroneCanGraphFrame?> watch();
}
