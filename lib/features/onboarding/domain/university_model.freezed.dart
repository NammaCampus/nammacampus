// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'university_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

UniversityModel _$UniversityModelFromJson(Map<String, dynamic> json) {
  return _UniversityModel.fromJson(json);
}

/// @nodoc
mixin _$UniversityModel {
  String get universityId => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get logoUrl => throw _privateConstructorUsedError;
  List<String> get courses => throw _privateConstructorUsedError;

  /// Serializes this UniversityModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UniversityModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UniversityModelCopyWith<UniversityModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UniversityModelCopyWith<$Res> {
  factory $UniversityModelCopyWith(
    UniversityModel value,
    $Res Function(UniversityModel) then,
  ) = _$UniversityModelCopyWithImpl<$Res, UniversityModel>;
  @useResult
  $Res call({
    String universityId,
    String name,
    String logoUrl,
    List<String> courses,
  });
}

/// @nodoc
class _$UniversityModelCopyWithImpl<$Res, $Val extends UniversityModel>
    implements $UniversityModelCopyWith<$Res> {
  _$UniversityModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UniversityModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? universityId = null,
    Object? name = null,
    Object? logoUrl = null,
    Object? courses = null,
  }) {
    return _then(
      _value.copyWith(
            universityId: null == universityId
                ? _value.universityId
                : universityId // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            logoUrl: null == logoUrl
                ? _value.logoUrl
                : logoUrl // ignore: cast_nullable_to_non_nullable
                      as String,
            courses: null == courses
                ? _value.courses
                : courses // ignore: cast_nullable_to_non_nullable
                      as List<String>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$UniversityModelImplCopyWith<$Res>
    implements $UniversityModelCopyWith<$Res> {
  factory _$$UniversityModelImplCopyWith(
    _$UniversityModelImpl value,
    $Res Function(_$UniversityModelImpl) then,
  ) = __$$UniversityModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String universityId,
    String name,
    String logoUrl,
    List<String> courses,
  });
}

/// @nodoc
class __$$UniversityModelImplCopyWithImpl<$Res>
    extends _$UniversityModelCopyWithImpl<$Res, _$UniversityModelImpl>
    implements _$$UniversityModelImplCopyWith<$Res> {
  __$$UniversityModelImplCopyWithImpl(
    _$UniversityModelImpl _value,
    $Res Function(_$UniversityModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of UniversityModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? universityId = null,
    Object? name = null,
    Object? logoUrl = null,
    Object? courses = null,
  }) {
    return _then(
      _$UniversityModelImpl(
        universityId: null == universityId
            ? _value.universityId
            : universityId // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        logoUrl: null == logoUrl
            ? _value.logoUrl
            : logoUrl // ignore: cast_nullable_to_non_nullable
                  as String,
        courses: null == courses
            ? _value._courses
            : courses // ignore: cast_nullable_to_non_nullable
                  as List<String>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$UniversityModelImpl extends _UniversityModel {
  const _$UniversityModelImpl({
    this.universityId = '',
    this.name = '',
    this.logoUrl = '',
    final List<String> courses = const [],
  }) : _courses = courses,
       super._();

  factory _$UniversityModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$UniversityModelImplFromJson(json);

  @override
  @JsonKey()
  final String universityId;
  @override
  @JsonKey()
  final String name;
  @override
  @JsonKey()
  final String logoUrl;
  final List<String> _courses;
  @override
  @JsonKey()
  List<String> get courses {
    if (_courses is EqualUnmodifiableListView) return _courses;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_courses);
  }

  @override
  String toString() {
    return 'UniversityModel(universityId: $universityId, name: $name, logoUrl: $logoUrl, courses: $courses)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UniversityModelImpl &&
            (identical(other.universityId, universityId) ||
                other.universityId == universityId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.logoUrl, logoUrl) || other.logoUrl == logoUrl) &&
            const DeepCollectionEquality().equals(other._courses, _courses));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    universityId,
    name,
    logoUrl,
    const DeepCollectionEquality().hash(_courses),
  );

  /// Create a copy of UniversityModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UniversityModelImplCopyWith<_$UniversityModelImpl> get copyWith =>
      __$$UniversityModelImplCopyWithImpl<_$UniversityModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$UniversityModelImplToJson(this);
  }
}

abstract class _UniversityModel extends UniversityModel {
  const factory _UniversityModel({
    final String universityId,
    final String name,
    final String logoUrl,
    final List<String> courses,
  }) = _$UniversityModelImpl;
  const _UniversityModel._() : super._();

  factory _UniversityModel.fromJson(Map<String, dynamic> json) =
      _$UniversityModelImpl.fromJson;

  @override
  String get universityId;
  @override
  String get name;
  @override
  String get logoUrl;
  @override
  List<String> get courses;

  /// Create a copy of UniversityModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UniversityModelImplCopyWith<_$UniversityModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
