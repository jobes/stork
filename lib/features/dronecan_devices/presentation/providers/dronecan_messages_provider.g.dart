// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dronecan_messages_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(droneCanMessagesRepository)
final droneCanMessagesRepositoryProvider =
    DroneCanMessagesRepositoryProvider._();

final class DroneCanMessagesRepositoryProvider
    extends
        $FunctionalProvider<
          DroneCanMessagesRepository,
          DroneCanMessagesRepository,
          DroneCanMessagesRepository
        >
    with $Provider<DroneCanMessagesRepository> {
  DroneCanMessagesRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'droneCanMessagesRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$droneCanMessagesRepositoryHash();

  @$internal
  @override
  $ProviderElement<DroneCanMessagesRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  DroneCanMessagesRepository create(Ref ref) {
    return droneCanMessagesRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DroneCanMessagesRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DroneCanMessagesRepository>(value),
    );
  }
}

String _$droneCanMessagesRepositoryHash() =>
    r'28a414f9f1c1fc83a5345d49e279d158296325d7';

@ProviderFor(DroneCanMessages)
final droneCanMessagesProvider = DroneCanMessagesProvider._();

final class DroneCanMessagesProvider
    extends $NotifierProvider<DroneCanMessages, int> {
  DroneCanMessagesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'droneCanMessagesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$droneCanMessagesHash();

  @$internal
  @override
  DroneCanMessages create() => DroneCanMessages();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$droneCanMessagesHash() => r'91b5468d9398a57a30093efa8b998307498a08bb';

abstract class _$DroneCanMessages extends $Notifier<int> {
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
