// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'resource_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

ResourceModel _$ResourceModelFromJson(Map<String, dynamic> json) {
  return _ResourceModel.fromJson(json);
}

/// @nodoc
mixin _$ResourceModel {
  String get id => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get subjectName => throw _privateConstructorUsedError;
  String get subjectCode => throw _privateConstructorUsedError;
  ResourceCategory get category => throw _privateConstructorUsedError;
  int? get unit => throw _privateConstructorUsedError;
  String get fileUrl => throw _privateConstructorUsedError;
  int get sizeInBytes => throw _privateConstructorUsedError;
  @TimestampConverter()
  DateTime get uploadedAt => throw _privateConstructorUsedError;

  /// Serializes this ResourceModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ResourceModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ResourceModelCopyWith<ResourceModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ResourceModelCopyWith<$Res> {
  factory $ResourceModelCopyWith(
    ResourceModel value,
    $Res Function(ResourceModel) then,
  ) = _$ResourceModelCopyWithImpl<$Res, ResourceModel>;
  @useResult
  $Res call({
    String id,
    String title,
    String subjectName,
    String subjectCode,
    ResourceCategory category,
    int? unit,
    String fileUrl,
    int sizeInBytes,
    @TimestampConverter() DateTime uploadedAt,
  });
}

/// @nodoc
class _$ResourceModelCopyWithImpl<$Res, $Val extends ResourceModel>
    implements $ResourceModelCopyWith<$Res> {
  _$ResourceModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ResourceModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? subjectName = null,
    Object? subjectCode = null,
    Object? category = null,
    Object? unit = freezed,
    Object? fileUrl = null,
    Object? sizeInBytes = null,
    Object? uploadedAt = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            title: null == title
                ? _value.title
                : title // ignore: cast_nullable_to_non_nullable
                      as String,
            subjectName: null == subjectName
                ? _value.subjectName
                : subjectName // ignore: cast_nullable_to_non_nullable
                      as String,
            subjectCode: null == subjectCode
                ? _value.subjectCode
                : subjectCode // ignore: cast_nullable_to_non_nullable
                      as String,
            category: null == category
                ? _value.category
                : category // ignore: cast_nullable_to_non_nullable
                      as ResourceCategory,
            unit: freezed == unit
                ? _value.unit
                : unit // ignore: cast_nullable_to_non_nullable
                      as int?,
            fileUrl: null == fileUrl
                ? _value.fileUrl
                : fileUrl // ignore: cast_nullable_to_non_nullable
                      as String,
            sizeInBytes: null == sizeInBytes
                ? _value.sizeInBytes
                : sizeInBytes // ignore: cast_nullable_to_non_nullable
                      as int,
            uploadedAt: null == uploadedAt
                ? _value.uploadedAt
                : uploadedAt // ignore: cast_nullable_to_non_nullable
                      as DateTime,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ResourceModelImplCopyWith<$Res>
    implements $ResourceModelCopyWith<$Res> {
  factory _$$ResourceModelImplCopyWith(
    _$ResourceModelImpl value,
    $Res Function(_$ResourceModelImpl) then,
  ) = __$$ResourceModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String title,
    String subjectName,
    String subjectCode,
    ResourceCategory category,
    int? unit,
    String fileUrl,
    int sizeInBytes,
    @TimestampConverter() DateTime uploadedAt,
  });
}

/// @nodoc
class __$$ResourceModelImplCopyWithImpl<$Res>
    extends _$ResourceModelCopyWithImpl<$Res, _$ResourceModelImpl>
    implements _$$ResourceModelImplCopyWith<$Res> {
  __$$ResourceModelImplCopyWithImpl(
    _$ResourceModelImpl _value,
    $Res Function(_$ResourceModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ResourceModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? subjectName = null,
    Object? subjectCode = null,
    Object? category = null,
    Object? unit = freezed,
    Object? fileUrl = null,
    Object? sizeInBytes = null,
    Object? uploadedAt = null,
  }) {
    return _then(
      _$ResourceModelImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        title: null == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        subjectName: null == subjectName
            ? _value.subjectName
            : subjectName // ignore: cast_nullable_to_non_nullable
                  as String,
        subjectCode: null == subjectCode
            ? _value.subjectCode
            : subjectCode // ignore: cast_nullable_to_non_nullable
                  as String,
        category: null == category
            ? _value.category
            : category // ignore: cast_nullable_to_non_nullable
                  as ResourceCategory,
        unit: freezed == unit
            ? _value.unit
            : unit // ignore: cast_nullable_to_non_nullable
                  as int?,
        fileUrl: null == fileUrl
            ? _value.fileUrl
            : fileUrl // ignore: cast_nullable_to_non_nullable
                  as String,
        sizeInBytes: null == sizeInBytes
            ? _value.sizeInBytes
            : sizeInBytes // ignore: cast_nullable_to_non_nullable
                  as int,
        uploadedAt: null == uploadedAt
            ? _value.uploadedAt
            : uploadedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ResourceModelImpl extends _ResourceModel {
  const _$ResourceModelImpl({
    required this.id,
    required this.title,
    required this.subjectName,
    required this.subjectCode,
    required this.category,
    this.unit,
    required this.fileUrl,
    required this.sizeInBytes,
    @TimestampConverter() required this.uploadedAt,
  }) : super._();

  factory _$ResourceModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$ResourceModelImplFromJson(json);

  @override
  final String id;
  @override
  final String title;
  @override
  final String subjectName;
  @override
  final String subjectCode;
  @override
  final ResourceCategory category;
  @override
  final int? unit;
  @override
  final String fileUrl;
  @override
  final int sizeInBytes;
  @override
  @TimestampConverter()
  final DateTime uploadedAt;

  @override
  String toString() {
    return 'ResourceModel(id: $id, title: $title, subjectName: $subjectName, subjectCode: $subjectCode, category: $category, unit: $unit, fileUrl: $fileUrl, sizeInBytes: $sizeInBytes, uploadedAt: $uploadedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ResourceModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.subjectName, subjectName) ||
                other.subjectName == subjectName) &&
            (identical(other.subjectCode, subjectCode) ||
                other.subjectCode == subjectCode) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.unit, unit) || other.unit == unit) &&
            (identical(other.fileUrl, fileUrl) || other.fileUrl == fileUrl) &&
            (identical(other.sizeInBytes, sizeInBytes) ||
                other.sizeInBytes == sizeInBytes) &&
            (identical(other.uploadedAt, uploadedAt) ||
                other.uploadedAt == uploadedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    title,
    subjectName,
    subjectCode,
    category,
    unit,
    fileUrl,
    sizeInBytes,
    uploadedAt,
  );

  /// Create a copy of ResourceModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ResourceModelImplCopyWith<_$ResourceModelImpl> get copyWith =>
      __$$ResourceModelImplCopyWithImpl<_$ResourceModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ResourceModelImplToJson(this);
  }
}

abstract class _ResourceModel extends ResourceModel {
  const factory _ResourceModel({
    required final String id,
    required final String title,
    required final String subjectName,
    required final String subjectCode,
    required final ResourceCategory category,
    final int? unit,
    required final String fileUrl,
    required final int sizeInBytes,
    @TimestampConverter() required final DateTime uploadedAt,
  }) = _$ResourceModelImpl;
  const _ResourceModel._() : super._();

  factory _ResourceModel.fromJson(Map<String, dynamic> json) =
      _$ResourceModelImpl.fromJson;

  @override
  String get id;
  @override
  String get title;
  @override
  String get subjectName;
  @override
  String get subjectCode;
  @override
  ResourceCategory get category;
  @override
  int? get unit;
  @override
  String get fileUrl;
  @override
  int get sizeInBytes;
  @override
  @TimestampConverter()
  DateTime get uploadedAt;

  /// Create a copy of ResourceModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ResourceModelImplCopyWith<_$ResourceModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
