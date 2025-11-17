// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'water_meter.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

WaterMeter _$WaterMeterFromJson(Map<String, dynamic> json) {
  return _WaterMeter.fromJson(json);
}

/// @nodoc
mixin _$WaterMeter {
  int get id => throw _privateConstructorUsedError;
  int get customerId => throw _privateConstructorUsedError;
  String get customerName => throw _privateConstructorUsedError;
  String get meterNumber => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  double get currentReading => throw _privateConstructorUsedError;
  double get previousReading => throw _privateConstructorUsedError;
  DateTime? get lastReadingDate => throw _privateConstructorUsedError;
  DateTime? get installedAt => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;

  /// Serializes this WaterMeter to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of WaterMeter
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $WaterMeterCopyWith<WaterMeter> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $WaterMeterCopyWith<$Res> {
  factory $WaterMeterCopyWith(
          WaterMeter value, $Res Function(WaterMeter) then) =
      _$WaterMeterCopyWithImpl<$Res, WaterMeter>;
  @useResult
  $Res call(
      {int id,
      int customerId,
      String customerName,
      String meterNumber,
      String status,
      double currentReading,
      double previousReading,
      DateTime? lastReadingDate,
      DateTime? installedAt,
      DateTime? createdAt});
}

/// @nodoc
class _$WaterMeterCopyWithImpl<$Res, $Val extends WaterMeter>
    implements $WaterMeterCopyWith<$Res> {
  _$WaterMeterCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of WaterMeter
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? customerId = null,
    Object? customerName = null,
    Object? meterNumber = null,
    Object? status = null,
    Object? currentReading = null,
    Object? previousReading = null,
    Object? lastReadingDate = freezed,
    Object? installedAt = freezed,
    Object? createdAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      customerId: null == customerId
          ? _value.customerId
          : customerId // ignore: cast_nullable_to_non_nullable
              as int,
      customerName: null == customerName
          ? _value.customerName
          : customerName // ignore: cast_nullable_to_non_nullable
              as String,
      meterNumber: null == meterNumber
          ? _value.meterNumber
          : meterNumber // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      currentReading: null == currentReading
          ? _value.currentReading
          : currentReading // ignore: cast_nullable_to_non_nullable
              as double,
      previousReading: null == previousReading
          ? _value.previousReading
          : previousReading // ignore: cast_nullable_to_non_nullable
              as double,
      lastReadingDate: freezed == lastReadingDate
          ? _value.lastReadingDate
          : lastReadingDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      installedAt: freezed == installedAt
          ? _value.installedAt
          : installedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$WaterMeterImplCopyWith<$Res>
    implements $WaterMeterCopyWith<$Res> {
  factory _$$WaterMeterImplCopyWith(
          _$WaterMeterImpl value, $Res Function(_$WaterMeterImpl) then) =
      __$$WaterMeterImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      int customerId,
      String customerName,
      String meterNumber,
      String status,
      double currentReading,
      double previousReading,
      DateTime? lastReadingDate,
      DateTime? installedAt,
      DateTime? createdAt});
}

/// @nodoc
class __$$WaterMeterImplCopyWithImpl<$Res>
    extends _$WaterMeterCopyWithImpl<$Res, _$WaterMeterImpl>
    implements _$$WaterMeterImplCopyWith<$Res> {
  __$$WaterMeterImplCopyWithImpl(
      _$WaterMeterImpl _value, $Res Function(_$WaterMeterImpl) _then)
      : super(_value, _then);

  /// Create a copy of WaterMeter
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? customerId = null,
    Object? customerName = null,
    Object? meterNumber = null,
    Object? status = null,
    Object? currentReading = null,
    Object? previousReading = null,
    Object? lastReadingDate = freezed,
    Object? installedAt = freezed,
    Object? createdAt = freezed,
  }) {
    return _then(_$WaterMeterImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      customerId: null == customerId
          ? _value.customerId
          : customerId // ignore: cast_nullable_to_non_nullable
              as int,
      customerName: null == customerName
          ? _value.customerName
          : customerName // ignore: cast_nullable_to_non_nullable
              as String,
      meterNumber: null == meterNumber
          ? _value.meterNumber
          : meterNumber // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      currentReading: null == currentReading
          ? _value.currentReading
          : currentReading // ignore: cast_nullable_to_non_nullable
              as double,
      previousReading: null == previousReading
          ? _value.previousReading
          : previousReading // ignore: cast_nullable_to_non_nullable
              as double,
      lastReadingDate: freezed == lastReadingDate
          ? _value.lastReadingDate
          : lastReadingDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      installedAt: freezed == installedAt
          ? _value.installedAt
          : installedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$WaterMeterImpl implements _WaterMeter {
  const _$WaterMeterImpl(
      {required this.id,
      required this.customerId,
      required this.customerName,
      required this.meterNumber,
      required this.status,
      required this.currentReading,
      required this.previousReading,
      this.lastReadingDate,
      this.installedAt,
      this.createdAt});

  factory _$WaterMeterImpl.fromJson(Map<String, dynamic> json) =>
      _$$WaterMeterImplFromJson(json);

  @override
  final int id;
  @override
  final int customerId;
  @override
  final String customerName;
  @override
  final String meterNumber;
  @override
  final String status;
  @override
  final double currentReading;
  @override
  final double previousReading;
  @override
  final DateTime? lastReadingDate;
  @override
  final DateTime? installedAt;
  @override
  final DateTime? createdAt;

  @override
  String toString() {
    return 'WaterMeter(id: $id, customerId: $customerId, customerName: $customerName, meterNumber: $meterNumber, status: $status, currentReading: $currentReading, previousReading: $previousReading, lastReadingDate: $lastReadingDate, installedAt: $installedAt, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$WaterMeterImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.customerId, customerId) ||
                other.customerId == customerId) &&
            (identical(other.customerName, customerName) ||
                other.customerName == customerName) &&
            (identical(other.meterNumber, meterNumber) ||
                other.meterNumber == meterNumber) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.currentReading, currentReading) ||
                other.currentReading == currentReading) &&
            (identical(other.previousReading, previousReading) ||
                other.previousReading == previousReading) &&
            (identical(other.lastReadingDate, lastReadingDate) ||
                other.lastReadingDate == lastReadingDate) &&
            (identical(other.installedAt, installedAt) ||
                other.installedAt == installedAt) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      customerId,
      customerName,
      meterNumber,
      status,
      currentReading,
      previousReading,
      lastReadingDate,
      installedAt,
      createdAt);

  /// Create a copy of WaterMeter
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$WaterMeterImplCopyWith<_$WaterMeterImpl> get copyWith =>
      __$$WaterMeterImplCopyWithImpl<_$WaterMeterImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$WaterMeterImplToJson(
      this,
    );
  }
}

abstract class _WaterMeter implements WaterMeter {
  const factory _WaterMeter(
      {required final int id,
      required final int customerId,
      required final String customerName,
      required final String meterNumber,
      required final String status,
      required final double currentReading,
      required final double previousReading,
      final DateTime? lastReadingDate,
      final DateTime? installedAt,
      final DateTime? createdAt}) = _$WaterMeterImpl;

  factory _WaterMeter.fromJson(Map<String, dynamic> json) =
      _$WaterMeterImpl.fromJson;

  @override
  int get id;
  @override
  int get customerId;
  @override
  String get customerName;
  @override
  String get meterNumber;
  @override
  String get status;
  @override
  double get currentReading;
  @override
  double get previousReading;
  @override
  DateTime? get lastReadingDate;
  @override
  DateTime? get installedAt;
  @override
  DateTime? get createdAt;

  /// Create a copy of WaterMeter
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$WaterMeterImplCopyWith<_$WaterMeterImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

MeterReading _$MeterReadingFromJson(Map<String, dynamic> json) {
  return _MeterReading.fromJson(json);
}

/// @nodoc
mixin _$MeterReading {
  int get id => throw _privateConstructorUsedError;
  int get meterId => throw _privateConstructorUsedError;
  double get reading => throw _privateConstructorUsedError;
  double get consumption => throw _privateConstructorUsedError;
  DateTime get readingDate => throw _privateConstructorUsedError;
  String? get photoUrl => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;
  int? get recordedBy => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;

  /// Serializes this MeterReading to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MeterReading
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MeterReadingCopyWith<MeterReading> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MeterReadingCopyWith<$Res> {
  factory $MeterReadingCopyWith(
          MeterReading value, $Res Function(MeterReading) then) =
      _$MeterReadingCopyWithImpl<$Res, MeterReading>;
  @useResult
  $Res call(
      {int id,
      int meterId,
      double reading,
      double consumption,
      DateTime readingDate,
      String? photoUrl,
      String? notes,
      int? recordedBy,
      DateTime? createdAt});
}

/// @nodoc
class _$MeterReadingCopyWithImpl<$Res, $Val extends MeterReading>
    implements $MeterReadingCopyWith<$Res> {
  _$MeterReadingCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MeterReading
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? meterId = null,
    Object? reading = null,
    Object? consumption = null,
    Object? readingDate = null,
    Object? photoUrl = freezed,
    Object? notes = freezed,
    Object? recordedBy = freezed,
    Object? createdAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      meterId: null == meterId
          ? _value.meterId
          : meterId // ignore: cast_nullable_to_non_nullable
              as int,
      reading: null == reading
          ? _value.reading
          : reading // ignore: cast_nullable_to_non_nullable
              as double,
      consumption: null == consumption
          ? _value.consumption
          : consumption // ignore: cast_nullable_to_non_nullable
              as double,
      readingDate: null == readingDate
          ? _value.readingDate
          : readingDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      photoUrl: freezed == photoUrl
          ? _value.photoUrl
          : photoUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      recordedBy: freezed == recordedBy
          ? _value.recordedBy
          : recordedBy // ignore: cast_nullable_to_non_nullable
              as int?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MeterReadingImplCopyWith<$Res>
    implements $MeterReadingCopyWith<$Res> {
  factory _$$MeterReadingImplCopyWith(
          _$MeterReadingImpl value, $Res Function(_$MeterReadingImpl) then) =
      __$$MeterReadingImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      int meterId,
      double reading,
      double consumption,
      DateTime readingDate,
      String? photoUrl,
      String? notes,
      int? recordedBy,
      DateTime? createdAt});
}

/// @nodoc
class __$$MeterReadingImplCopyWithImpl<$Res>
    extends _$MeterReadingCopyWithImpl<$Res, _$MeterReadingImpl>
    implements _$$MeterReadingImplCopyWith<$Res> {
  __$$MeterReadingImplCopyWithImpl(
      _$MeterReadingImpl _value, $Res Function(_$MeterReadingImpl) _then)
      : super(_value, _then);

  /// Create a copy of MeterReading
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? meterId = null,
    Object? reading = null,
    Object? consumption = null,
    Object? readingDate = null,
    Object? photoUrl = freezed,
    Object? notes = freezed,
    Object? recordedBy = freezed,
    Object? createdAt = freezed,
  }) {
    return _then(_$MeterReadingImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      meterId: null == meterId
          ? _value.meterId
          : meterId // ignore: cast_nullable_to_non_nullable
              as int,
      reading: null == reading
          ? _value.reading
          : reading // ignore: cast_nullable_to_non_nullable
              as double,
      consumption: null == consumption
          ? _value.consumption
          : consumption // ignore: cast_nullable_to_non_nullable
              as double,
      readingDate: null == readingDate
          ? _value.readingDate
          : readingDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      photoUrl: freezed == photoUrl
          ? _value.photoUrl
          : photoUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      recordedBy: freezed == recordedBy
          ? _value.recordedBy
          : recordedBy // ignore: cast_nullable_to_non_nullable
              as int?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MeterReadingImpl implements _MeterReading {
  const _$MeterReadingImpl(
      {required this.id,
      required this.meterId,
      required this.reading,
      required this.consumption,
      required this.readingDate,
      this.photoUrl,
      this.notes,
      this.recordedBy,
      this.createdAt});

  factory _$MeterReadingImpl.fromJson(Map<String, dynamic> json) =>
      _$$MeterReadingImplFromJson(json);

  @override
  final int id;
  @override
  final int meterId;
  @override
  final double reading;
  @override
  final double consumption;
  @override
  final DateTime readingDate;
  @override
  final String? photoUrl;
  @override
  final String? notes;
  @override
  final int? recordedBy;
  @override
  final DateTime? createdAt;

  @override
  String toString() {
    return 'MeterReading(id: $id, meterId: $meterId, reading: $reading, consumption: $consumption, readingDate: $readingDate, photoUrl: $photoUrl, notes: $notes, recordedBy: $recordedBy, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MeterReadingImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.meterId, meterId) || other.meterId == meterId) &&
            (identical(other.reading, reading) || other.reading == reading) &&
            (identical(other.consumption, consumption) ||
                other.consumption == consumption) &&
            (identical(other.readingDate, readingDate) ||
                other.readingDate == readingDate) &&
            (identical(other.photoUrl, photoUrl) ||
                other.photoUrl == photoUrl) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.recordedBy, recordedBy) ||
                other.recordedBy == recordedBy) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, meterId, reading,
      consumption, readingDate, photoUrl, notes, recordedBy, createdAt);

  /// Create a copy of MeterReading
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MeterReadingImplCopyWith<_$MeterReadingImpl> get copyWith =>
      __$$MeterReadingImplCopyWithImpl<_$MeterReadingImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MeterReadingImplToJson(
      this,
    );
  }
}

abstract class _MeterReading implements MeterReading {
  const factory _MeterReading(
      {required final int id,
      required final int meterId,
      required final double reading,
      required final double consumption,
      required final DateTime readingDate,
      final String? photoUrl,
      final String? notes,
      final int? recordedBy,
      final DateTime? createdAt}) = _$MeterReadingImpl;

  factory _MeterReading.fromJson(Map<String, dynamic> json) =
      _$MeterReadingImpl.fromJson;

  @override
  int get id;
  @override
  int get meterId;
  @override
  double get reading;
  @override
  double get consumption;
  @override
  DateTime get readingDate;
  @override
  String? get photoUrl;
  @override
  String? get notes;
  @override
  int? get recordedBy;
  @override
  DateTime? get createdAt;

  /// Create a copy of MeterReading
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MeterReadingImplCopyWith<_$MeterReadingImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
