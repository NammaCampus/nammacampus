// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'data_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$userRepositoryHash() => r'1a4e42f29e04239b4ad4b601f59649a769f6431e';

/// See also [userRepository].
@ProviderFor(userRepository)
final userRepositoryProvider = AutoDisposeProvider<UserRepository>.internal(
  userRepository,
  name: r'userRepositoryProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$userRepositoryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef UserRepositoryRef = AutoDisposeProviderRef<UserRepository>;
String _$resourceRepositoryHash() =>
    r'aa012c156f9daa5388e693351087ab4176ec47e4';

/// See also [resourceRepository].
@ProviderFor(resourceRepository)
final resourceRepositoryProvider =
    AutoDisposeProvider<ResourceRepository>.internal(
      resourceRepository,
      name: r'resourceRepositoryProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$resourceRepositoryHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef ResourceRepositoryRef = AutoDisposeProviderRef<ResourceRepository>;
String _$universityRepositoryHash() =>
    r'08e1d67f21346b7bcfb284dc031de3d37e87c71a';

/// See also [universityRepository].
@ProviderFor(universityRepository)
final universityRepositoryProvider =
    AutoDisposeProvider<UniversityRepository>.internal(
      universityRepository,
      name: r'universityRepositoryProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$universityRepositoryHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef UniversityRepositoryRef = AutoDisposeProviderRef<UniversityRepository>;
String _$universitiesHash() => r'e9363f02b953716ca957847ddcf10b519f003a1e';

/// See also [universities].
@ProviderFor(universities)
final universitiesProvider =
    AutoDisposeFutureProvider<List<UniversityModel>>.internal(
      universities,
      name: r'universitiesProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$universitiesHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef UniversitiesRef = AutoDisposeFutureProviderRef<List<UniversityModel>>;
String _$userProfileStreamHash() => r'52ae4fea8b7417ea035584ed6adb0b56214967c3';

/// See also [userProfileStream].
@ProviderFor(userProfileStream)
final userProfileStreamProvider =
    AutoDisposeStreamProvider<UserModel?>.internal(
      userProfileStream,
      name: r'userProfileStreamProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$userProfileStreamHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef UserProfileStreamRef = AutoDisposeStreamProviderRef<UserModel?>;
String _$personalizedResourcesHash() =>
    r'f01fee525bcea772245ff092826b1ccba2e3a03b';

/// See also [personalizedResources].
@ProviderFor(personalizedResources)
final personalizedResourcesProvider =
    AutoDisposeFutureProvider<List<ResourceModel>>.internal(
      personalizedResources,
      name: r'personalizedResourcesProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$personalizedResourcesHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef PersonalizedResourcesRef =
    AutoDisposeFutureProviderRef<List<ResourceModel>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
