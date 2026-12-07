import 'dart:async';

import 'package:stork/features/dronecan_devices/data/repositories/dronecan_generator_repository_impl.dart';
import 'package:stork/features/dronecan_devices/domain/models/dronecan_generator.dart';
import 'package:stork/features/dronecan_devices/domain/repositories/dronecan_generator_repository.dart';

class FakeDroneCanGeneratorRepository implements DroneCanGeneratorRepository {
  final messages = <DroneCanGeneratedMessage>[];
  final changes = StreamController<DroneCanGeneratorConnection>.broadcast(
    sync: true,
  );
  DroneCanGeneratorConnection connection = const DroneCanGeneratorConnection(
    nodeId: 42,
    gateway: '192.0.2.1:2000',
  );
  bool fail = false;
  final failingTypeIds = <int>{};

  @override
  Stream<DroneCanGeneratorConnection> watchConnection() =>
      Stream<DroneCanGeneratorConnection>.multi((controller) {
        final subscription = changes.stream.listen(controller.add);
        controller.onCancel = subscription.cancel;
        controller.add(connection);
      });

  void updateConnection(DroneCanGeneratorConnection value) {
    connection = value;
    changes.add(value);
  }

  @override
  DroneCanGeneratedMessage prepare(
    DroneCanMessageTemplate template,
    Map<String, String> values,
  ) => encodeDroneCanTestMessage(template, values);

  @override
  void send(DroneCanGeneratedMessage message) {
    if (fail || failingTypeIds.contains(message.id) || !connection.ready) {
      throw StateError('Test send failure');
    }
    messages.add(message);
  }
}
