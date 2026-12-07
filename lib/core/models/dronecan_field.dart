/// A decoded protocol field, before presentation-specific filtering.
class DroneCanField {
  const DroneCanField(
    this.name,
    this.value, {
    this.unit = '',
    this.children = const [],
  });
  final String name, unit;
  final Object? value;
  final List<DroneCanField> children;
}
