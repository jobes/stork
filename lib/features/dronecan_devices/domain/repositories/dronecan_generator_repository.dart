import '../models/dronecan_generator.dart';

abstract interface class DroneCanGeneratorRepository {
  Stream<DroneCanGeneratorConnection> watchConnection();

  DroneCanGeneratedMessage prepare(
    DroneCanMessageTemplate template,
    Map<String, String> values,
  );

  /// Sends a broadcast to the gateway immediately or throws.
  /// This is not a recipient acknowledgement.
  void send(DroneCanGeneratedMessage message);
}
