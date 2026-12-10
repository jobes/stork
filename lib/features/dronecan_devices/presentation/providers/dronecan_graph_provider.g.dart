// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dronecan_graph_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(droneCanGraphRepository)
final droneCanGraphRepositoryProvider = DroneCanGraphRepositoryProvider._();

final class DroneCanGraphRepositoryProvider
    extends
        $FunctionalProvider<
          DroneCanGraphRepository,
          DroneCanGraphRepository,
          DroneCanGraphRepository
        >
    with $Provider<DroneCanGraphRepository> {
  DroneCanGraphRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'droneCanGraphRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$droneCanGraphRepositoryHash();

  @$internal
  @override
  $ProviderElement<DroneCanGraphRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  DroneCanGraphRepository create(Ref ref) {
    return droneCanGraphRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DroneCanGraphRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DroneCanGraphRepository>(value),
    );
  }
}

String _$droneCanGraphRepositoryHash() =>
    r'b5dc86b74ace5ea315247bd9837f1aa83660bcc5';

/// Capture survives tab/route changes. Packet rate never dictates paint rate.

@ProviderFor(DroneCanGraph)
final droneCanGraphProvider = DroneCanGraphProvider._();

/// Capture survives tab/route changes. Packet rate never dictates paint rate.
final class DroneCanGraphProvider
    extends $NotifierProvider<DroneCanGraph, int> {
  /// Capture survives tab/route changes. Packet rate never dictates paint rate.
  DroneCanGraphProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'droneCanGraphProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$droneCanGraphHash();

  @$internal
  @override
  DroneCanGraph create() => DroneCanGraph();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$droneCanGraphHash() => r'e0dceb00059c41296b4a2625b87de894c96419ef';

/// Capture survives tab/route changes. Packet rate never dictates paint rate.

abstract class _$DroneCanGraph extends $Notifier<int> {
  int build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<int, int>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<int, int>,
              int,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
