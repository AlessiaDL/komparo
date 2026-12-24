// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'avatar_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(avatar)
final avatarProvider = AvatarProvider._();

final class AvatarProvider
    extends
        $FunctionalProvider<
          AsyncValue<AvatarReference?>,
          AvatarReference?,
          Stream<AvatarReference?>
        >
    with $FutureModifier<AvatarReference?>, $StreamProvider<AvatarReference?> {
  AvatarProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'avatarProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$avatarHash();

  @$internal
  @override
  $StreamProviderElement<AvatarReference?> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<AvatarReference?> create(Ref ref) {
    return avatar(ref);
  }
}

String _$avatarHash() => r'11069c8127b0b512e66f5995fc7323456453bbd6';

@ProviderFor(avatarPhoto)
final avatarPhotoProvider = AvatarPhotoProvider._();

final class AvatarPhotoProvider
    extends $FunctionalProvider<Uint8List?, Uint8List?, Uint8List?>
    with $Provider<Uint8List?> {
  AvatarPhotoProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'avatarPhotoProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$avatarPhotoHash();

  @$internal
  @override
  $ProviderElement<Uint8List?> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Uint8List? create(Ref ref) {
    return avatarPhoto(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Uint8List? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Uint8List?>(value),
    );
  }
}

String _$avatarPhotoHash() => r'15e802cb2f47335505202a86693b9b1649b71d40';
