// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

UserModel _$UserModelFromJson(Map<String, dynamic> json) {
  return _UserModel.fromJson(json);
}

/// @nodoc
mixin _$UserModel {
  String get uid => throw _privateConstructorUsedError;
  String get email => throw _privateConstructorUsedError;
  String get universityId => throw _privateConstructorUsedError;
  String get courseId => throw _privateConstructorUsedError;
  int get semester => throw _privateConstructorUsedError;
  DateTime? get consentGivenAt => throw _privateConstructorUsedError;
  bool get analyticsConsent => throw _privateConstructorUsedError;
  String? get phoneNumber => throw _privateConstructorUsedError;

  /// Serializes this UserModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UserModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UserModelCopyWith<UserModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserModelCopyWith<$Res> {
  factory $UserModelCopyWith(UserModel value, $Res Function(UserModel) then) =
      _$UserModelCopyWithImpl<$Res, UserModel>;
  @useResult
  $Res call({
    String uid,
    String email,
    String universityId,
    String courseId,
    int semester,
    DateTime? consentGivenAt,
    bool analyticsConsent,
    String? phoneNumber,
  });
}

/// @nodoc
class _$UserModelCopyWithImpl<$Res, $Val extends UserModel>
    implements $UserModelCopyWith<$Res> {
  _$UserModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UserModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? uid = null,
    Object? email = null,
    Object? universityId = null,
    Object? courseId = null,
    Object? semester = null,
    Object? consentGivenAt = freezed,
    Object? analyticsConsent = null,
    Object? phoneNumber = freezed,
  }) {
    return _then(
      _value.copyWith(
            uid: null == uid
                ? _value.uid
                : uid // ignore: cast_nullable_to_non_nullable
                      as String,
            email: null == email
                ? _value.email
                : email // ignore: cast_nullable_to_non_nullable
                      as String,
            universityId: null == universityId
                ? _value.universityId
                : universityId // ignore: cast_nullable_to_non_nullable
                      as String,
            courseId: null == courseId
                ? _value.courseId
                : courseId // ignore: cast_nullable_to_non_nullable
                      as String,
            semester: null == semester
                ? _value.semester
                : semester // ignore: cast_nullable_to_non_nullable
                      as int,
            consentGivenAt: freezed == consentGivenAt
                ? _value.consentGivenAt
                : consentGivenAt // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            analyticsConsent: null == analyticsConsent
                ? _value.analyticsConsent
                : analyticsConsent // ignore: cast_nullable_to_non_nullable
                      as bool,
            phoneNumber: freezed == phoneNumber
                ? _value.phoneNumber
                : phoneNumber // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$UserModelImplCopyWith<$Res>
    implements $UserModelCopyWith<$Res> {
  factory _$$UserModelImplCopyWith(
    _$UserModelImpl value,
    $Res Function(_$UserModelImpl) then,
  ) = __$$UserModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String uid,
    String email,
    String universityId,
    String courseId,
    int semester,
    DateTime? consentGivenAt,
    bool analyticsConsent,
    String? phoneNumber,
  });
}

/// @nodoc
class __$$UserModelImplCopyWithImpl<$Res>
    extends _$UserModelCopyWithImpl<$Res, _$UserModelImpl>
    implements _$$UserModelImplCopyWith<$Res> {
  __$$UserModelImplCopyWithImpl(
    _$UserModelImpl _value,
    $Res Function(_$UserModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of UserModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? uid = null,
    Object? email = null,
    Object? universityId = null,
    Object? courseId = null,
    Object? semester = null,
    Object? consentGivenAt = freezed,
    Object? analyticsConsent = null,
    Object? phoneNumber = freezed,
  }) {
    return _then(
      _$UserModelImpl(
        uid: null == uid
            ? _value.uid
            : uid // ignore: cast_nullable_to_non_nullable
                  as String,
        email: null == email
            ? _value.email
            : email // ignore: cast_nullable_to_non_nullable
                  as String,
        universityId: null == universityId
            ? _value.universityId
            : universityId // ignore: cast_nullable_to_non_nullable
                  as String,
        courseId: null == courseId
            ? _value.courseId
            : courseId // ignore: cast_nullable_to_non_nullable
                  as String,
        semester: null == semester
            ? _value.semester
            : semester // ignore: cast_nullable_to_non_nullable
                  as int,
        consentGivenAt: freezed == consentGivenAt
            ? _value.consentGivenAt
            : consentGivenAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        analyticsConsent: null == analyticsConsent
            ? _value.analyticsConsent
            : analyticsConsent // ignore: cast_nullable_to_non_nullable
                  as bool,
        phoneNumber: freezed == phoneNumber
            ? _value.phoneNumber
            : phoneNumber // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$UserModelImpl implements _UserModel {
  const _$UserModelImpl({
    this.uid = '',
    this.email = '',
    this.universityId = '',
    this.courseId = '',
    this.semester = 0,
    this.consentGivenAt,
    this.analyticsConsent = true,
    this.phoneNumber,
  });

  factory _$UserModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserModelImplFromJson(json);

  @override
  @JsonKey()
  final String uid;
  @override
  @JsonKey()
  final String email;
  @override
  @JsonKey()
  final String universityId;
  @override
  @JsonKey()
  final String courseId;
  @override
  @JsonKey()
  final int semester;
  @override
  final DateTime? consentGivenAt;
  @override
  @JsonKey()
  final bool analyticsConsent;
  @override
  final String? phoneNumber;

  @override
  String toString() {
    return 'UserModel(uid: $uid, email: $email, universityId: $universityId, courseId: $courseId, semester: $semester, consentGivenAt: $consentGivenAt, analyticsConsent: $analyticsConsent, phoneNumber: $phoneNumber)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserModelImpl &&
            (identical(other.uid, uid) || other.uid == uid) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.universityId, universityId) ||
                other.universityId == universityId) &&
            (identical(other.courseId, courseId) ||
                other.courseId == courseId) &&
            (identical(other.semester, semester) ||
                other.semester == semester) &&
            (identical(other.consentGivenAt, consentGivenAt) ||
                other.consentGivenAt == consentGivenAt) &&
            (identical(other.analyticsConsent, analyticsConsent) ||
                other.analyticsConsent == analyticsConsent) &&
            (identical(other.phoneNumber, phoneNumber) ||
                other.phoneNumber == phoneNumber));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    uid,
    email,
    universityId,
    courseId,
    semester,
    consentGivenAt,
    analyticsConsent,
    phoneNumber,
  );

  /// Create a copy of UserModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserModelImplCopyWith<_$UserModelImpl> get copyWith =>
      __$$UserModelImplCopyWithImpl<_$UserModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserModelImplToJson(this);
  }
}

abstract class _UserModel implements UserModel {
  const factory _UserModel({
    final String uid,
    final String email,
    final String universityId,
    final String courseId,
    final int semester,
    final DateTime? consentGivenAt,
    final bool analyticsConsent,
    final String? phoneNumber,
  }) = _$UserModelImpl;

  factory _UserModel.fromJson(Map<String, dynamic> json) =
      _$UserModelImpl.fromJson;

  @override
  String get uid;
  @override
  String get email;
  @override
  String get universityId;
  @override
  String get courseId;
  @override
  int get semester;
  @override
  DateTime? get consentGivenAt;
  @override
  bool get analyticsConsent;
  @override
  String? get phoneNumber;

  /// Create a copy of UserModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserModelImplCopyWith<_$UserModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
