// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dronecan_generator_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(droneCanGeneratorRepository)
final droneCanGeneratorRepositoryProvider =
    DroneCanGeneratorRepositoryProvider._();

final class DroneCanGeneratorRepositoryProvider
    extends
        $FunctionalProvider<
          DroneCanGeneratorRepository,
          DroneCanGeneratorRepository,
          DroneCanGeneratorRepository
        >
    with $Provider<DroneCanGeneratorRepository> {
  DroneCanGeneratorRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'droneCanGeneratorRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$droneCanGeneratorRepositoryHash();

  @$internal
  @override
  $ProviderElement<DroneCanGeneratorRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  DroneCanGeneratorRepository create(Ref ref) {
    return droneCanGeneratorRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DroneCanGeneratorRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DroneCanGeneratorRepository>(value),
    );
  }
}

String _$droneCanGeneratorRepositoryHash() =>
    r'63057215f0818b68d527c9dc0fc117e2ba1265fc';

@ProviderFor(droneCanGeneratorConnection)
final droneCanGeneratorConnectionProvider =
    DroneCanGeneratorConnectionProvider._();

final class DroneCanGeneratorConnectionProvider
    extends
        $FunctionalProvider<
          AsyncValue<DroneCanGeneratorConnection>,
          DroneCanGeneratorConnection,
          Stream<DroneCanGeneratorConnection>
        >
    with
        $FutureModifier<DroneCanGeneratorConnection>,
        $StreamProvider<DroneCanGeneratorConnection> {
  DroneCanGeneratorConnectionProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'droneCanGeneratorConnectionProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$droneCanGeneratorConnectionHash();

  @$internal
  @override
  $StreamProviderElement<DroneCanGeneratorConnection> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<DroneCanGeneratorConnection> create(Ref ref) {
    return droneCanGeneratorConnection(ref);
  }
}

String _$droneCanGeneratorConnectionHash() =>
    r'87dd2bcb89d7059e362fdb65d5472b83ee20ca86';

/// Each message owns its draft, immutable active payload and repeat timer.
/// The app session survives route changes and never resumes automatically.

@ProviderFor(DroneCanGenerator)
final droneCanGeneratorProvider = DroneCanGeneratorProvider._();

/// Each message owns its draft, immutable active payload and repeat timer.
/// The app session survives route changes and never resumes automatically.
final class DroneCanGeneratorProvider
    extends $NotifierProvider<DroneCanGenerator, DroneCanGeneratorState> {
  /// Each message owns its draft, immutable active payload and repeat timer.
  /// The app session survives route changes and never resumes automatically.
  DroneCanGeneratorProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'droneCanGeneratorProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$droneCanGeneratorHash();

  @$internal
  @override
  DroneCanGenerator create() => DroneCanGenerator();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DroneCanGeneratorState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DroneCanGeneratorState>(value),
    );
  }
}

String _$droneCanGeneratorHash() => r'befb53a83752355175959d38ce943a6333290af5';

/// Each message owns its draft, immutable active payload and repeat timer.
/// The app session survives route changes and never resumes automatically.

abstract class _$DroneCanGenerator extends $Notifier<DroneCanGeneratorState> {
  DroneCanGeneratorState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<DroneCanGeneratorState, DroneCanGeneratorState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<DroneCanGeneratorState, DroneCanGeneratorState>,
              DroneCanGeneratorState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
