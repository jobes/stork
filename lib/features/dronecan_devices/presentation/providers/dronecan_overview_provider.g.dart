// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dronecan_overview_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(droneCanOverviewRepository)
final droneCanOverviewRepositoryProvider =
    DroneCanOverviewRepositoryProvider._();

final class DroneCanOverviewRepositoryProvider
    extends
        $FunctionalProvider<
          DroneCanOverviewRepository,
          DroneCanOverviewRepository,
          DroneCanOverviewRepository
        >
    with $Provider<DroneCanOverviewRepository> {
  DroneCanOverviewRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'droneCanOverviewRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$droneCanOverviewRepositoryHash();

  @$internal
  @override
  $ProviderElement<DroneCanOverviewRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  DroneCanOverviewRepository create(Ref ref) {
    return droneCanOverviewRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DroneCanOverviewRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DroneCanOverviewRepository>(value),
    );
  }
}

String _$droneCanOverviewRepositoryHash() =>
    r'a292b83c3e36714a2c71375070cf01d5cd0f4cdd';

/// Samples local counters while Overview is visible; no CAN requests are sent.

@ProviderFor(droneCanOverview)
final droneCanOverviewProvider = DroneCanOverviewProvider._();

/// Samples local counters while Overview is visible; no CAN requests are sent.

final class DroneCanOverviewProvider
    extends
        $FunctionalProvider<
          AsyncValue<DroneCanOverview>,
          DroneCanOverview,
          Stream<DroneCanOverview>
        >
    with $FutureModifier<DroneCanOverview>, $StreamProvider<DroneCanOverview> {
  /// Samples local counters while Overview is visible; no CAN requests are sent.
  DroneCanOverviewProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'droneCanOverviewProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$droneCanOverviewHash();

  @$internal
  @override
  $StreamProviderElement<DroneCanOverview> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<DroneCanOverview> create(Ref ref) {
    return droneCanOverview(ref);
  }
}

String _$droneCanOverviewHash() => r'1b189f1888caa1b01935ca2444ea3cabb603e26e';
