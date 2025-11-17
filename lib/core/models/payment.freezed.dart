// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'payment.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Payment _$PaymentFromJson(Map<String, dynamic> json) {
  return _Payment.fromJson(json);
}

/// @nodoc
mixin _$Payment {
  int get id => throw _privateConstructorUsedError;
  int get customerId => throw _privateConstructorUsedError;
  String get customerName => throw _privateConstructorUsedError;
  int get amount => throw _privateConstructorUsedError;
  DateTime get paymentDate => throw _privateConstructorUsedError;
  String get paymentMethod => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  bool get confirmed => throw _privateConstructorUsedError;
  int? get invoiceId => throw _privateConstructorUsedError;
  String? get receiptNumber => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;
  int? get confirmedBy => throw _privateConstructorUsedError;
  DateTime? get confirmedAt => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;

  /// Serializes this Payment to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Payment
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PaymentCopyWith<Payment> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PaymentCopyWith<$Res> {
  factory $PaymentCopyWith(Payment value, $Res Function(Payment) then) =
      _$PaymentCopyWithImpl<$Res, Payment>;
  @useResult
  $Res call(
      {int id,
      int customerId,
      String customerName,
      int amount,
      DateTime paymentDate,
      String paymentMethod,
      String status,
      bool confirmed,
      int? invoiceId,
      String? receiptNumber,
      String? notes,
      int? confirmedBy,
      DateTime? confirmedAt,
      DateTime? createdAt});
}

/// @nodoc
class _$PaymentCopyWithImpl<$Res, $Val extends Payment>
    implements $PaymentCopyWith<$Res> {
  _$PaymentCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Payment
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? customerId = null,
    Object? customerName = null,
    Object? amount = null,
    Object? paymentDate = null,
    Object? paymentMethod = null,
    Object? status = null,
    Object? confirmed = null,
    Object? invoiceId = freezed,
    Object? receiptNumber = freezed,
    Object? notes = freezed,
    Object? confirmedBy = freezed,
    Object? confirmedAt = freezed,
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
      amount: null == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as int,
      paymentDate: null == paymentDate
          ? _value.paymentDate
          : paymentDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      paymentMethod: null == paymentMethod
          ? _value.paymentMethod
          : paymentMethod // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      confirmed: null == confirmed
          ? _value.confirmed
          : confirmed // ignore: cast_nullable_to_non_nullable
              as bool,
      invoiceId: freezed == invoiceId
          ? _value.invoiceId
          : invoiceId // ignore: cast_nullable_to_non_nullable
              as int?,
      receiptNumber: freezed == receiptNumber
          ? _value.receiptNumber
          : receiptNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      confirmedBy: freezed == confirmedBy
          ? _value.confirmedBy
          : confirmedBy // ignore: cast_nullable_to_non_nullable
              as int?,
      confirmedAt: freezed == confirmedAt
          ? _value.confirmedAt
          : confirmedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PaymentImplCopyWith<$Res> implements $PaymentCopyWith<$Res> {
  factory _$$PaymentImplCopyWith(
          _$PaymentImpl value, $Res Function(_$PaymentImpl) then) =
      __$$PaymentImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      int customerId,
      String customerName,
      int amount,
      DateTime paymentDate,
      String paymentMethod,
      String status,
      bool confirmed,
      int? invoiceId,
      String? receiptNumber,
      String? notes,
      int? confirmedBy,
      DateTime? confirmedAt,
      DateTime? createdAt});
}

/// @nodoc
class __$$PaymentImplCopyWithImpl<$Res>
    extends _$PaymentCopyWithImpl<$Res, _$PaymentImpl>
    implements _$$PaymentImplCopyWith<$Res> {
  __$$PaymentImplCopyWithImpl(
      _$PaymentImpl _value, $Res Function(_$PaymentImpl) _then)
      : super(_value, _then);

  /// Create a copy of Payment
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? customerId = null,
    Object? customerName = null,
    Object? amount = null,
    Object? paymentDate = null,
    Object? paymentMethod = null,
    Object? status = null,
    Object? confirmed = null,
    Object? invoiceId = freezed,
    Object? receiptNumber = freezed,
    Object? notes = freezed,
    Object? confirmedBy = freezed,
    Object? confirmedAt = freezed,
    Object? createdAt = freezed,
  }) {
    return _then(_$PaymentImpl(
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
      amount: null == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as int,
      paymentDate: null == paymentDate
          ? _value.paymentDate
          : paymentDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      paymentMethod: null == paymentMethod
          ? _value.paymentMethod
          : paymentMethod // ignore: cast_nullable_to_non_nullable
              as String,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      confirmed: null == confirmed
          ? _value.confirmed
          : confirmed // ignore: cast_nullable_to_non_nullable
              as bool,
      invoiceId: freezed == invoiceId
          ? _value.invoiceId
          : invoiceId // ignore: cast_nullable_to_non_nullable
              as int?,
      receiptNumber: freezed == receiptNumber
          ? _value.receiptNumber
          : receiptNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      confirmedBy: freezed == confirmedBy
          ? _value.confirmedBy
          : confirmedBy // ignore: cast_nullable_to_non_nullable
              as int?,
      confirmedAt: freezed == confirmedAt
          ? _value.confirmedAt
          : confirmedAt // ignore: cast_nullable_to_non_nullable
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
class _$PaymentImpl implements _Payment {
  const _$PaymentImpl(
      {required this.id,
      required this.customerId,
      required this.customerName,
      required this.amount,
      required this.paymentDate,
      required this.paymentMethod,
      required this.status,
      required this.confirmed,
      this.invoiceId,
      this.receiptNumber,
      this.notes,
      this.confirmedBy,
      this.confirmedAt,
      this.createdAt});

  factory _$PaymentImpl.fromJson(Map<String, dynamic> json) =>
      _$$PaymentImplFromJson(json);

  @override
  final int id;
  @override
  final int customerId;
  @override
  final String customerName;
  @override
  final int amount;
  @override
  final DateTime paymentDate;
  @override
  final String paymentMethod;
  @override
  final String status;
  @override
  final bool confirmed;
  @override
  final int? invoiceId;
  @override
  final String? receiptNumber;
  @override
  final String? notes;
  @override
  final int? confirmedBy;
  @override
  final DateTime? confirmedAt;
  @override
  final DateTime? createdAt;

  @override
  String toString() {
    return 'Payment(id: $id, customerId: $customerId, customerName: $customerName, amount: $amount, paymentDate: $paymentDate, paymentMethod: $paymentMethod, status: $status, confirmed: $confirmed, invoiceId: $invoiceId, receiptNumber: $receiptNumber, notes: $notes, confirmedBy: $confirmedBy, confirmedAt: $confirmedAt, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PaymentImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.customerId, customerId) ||
                other.customerId == customerId) &&
            (identical(other.customerName, customerName) ||
                other.customerName == customerName) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.paymentDate, paymentDate) ||
                other.paymentDate == paymentDate) &&
            (identical(other.paymentMethod, paymentMethod) ||
                other.paymentMethod == paymentMethod) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.confirmed, confirmed) ||
                other.confirmed == confirmed) &&
            (identical(other.invoiceId, invoiceId) ||
                other.invoiceId == invoiceId) &&
            (identical(other.receiptNumber, receiptNumber) ||
                other.receiptNumber == receiptNumber) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.confirmedBy, confirmedBy) ||
                other.confirmedBy == confirmedBy) &&
            (identical(other.confirmedAt, confirmedAt) ||
                other.confirmedAt == confirmedAt) &&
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
      amount,
      paymentDate,
      paymentMethod,
      status,
      confirmed,
      invoiceId,
      receiptNumber,
      notes,
      confirmedBy,
      confirmedAt,
      createdAt);

  /// Create a copy of Payment
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PaymentImplCopyWith<_$PaymentImpl> get copyWith =>
      __$$PaymentImplCopyWithImpl<_$PaymentImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PaymentImplToJson(
      this,
    );
  }
}

abstract class _Payment implements Payment {
  const factory _Payment(
      {required final int id,
      required final int customerId,
      required final String customerName,
      required final int amount,
      required final DateTime paymentDate,
      required final String paymentMethod,
      required final String status,
      required final bool confirmed,
      final int? invoiceId,
      final String? receiptNumber,
      final String? notes,
      final int? confirmedBy,
      final DateTime? confirmedAt,
      final DateTime? createdAt}) = _$PaymentImpl;

  factory _Payment.fromJson(Map<String, dynamic> json) = _$PaymentImpl.fromJson;

  @override
  int get id;
  @override
  int get customerId;
  @override
  String get customerName;
  @override
  int get amount;
  @override
  DateTime get paymentDate;
  @override
  String get paymentMethod;
  @override
  String get status;
  @override
  bool get confirmed;
  @override
  int? get invoiceId;
  @override
  String? get receiptNumber;
  @override
  String? get notes;
  @override
  int? get confirmedBy;
  @override
  DateTime? get confirmedAt;
  @override
  DateTime? get createdAt;

  /// Create a copy of Payment
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PaymentImplCopyWith<_$PaymentImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PaymentListResponse _$PaymentListResponseFromJson(Map<String, dynamic> json) {
  return _PaymentListResponse.fromJson(json);
}

/// @nodoc
mixin _$PaymentListResponse {
  List<Payment> get data => throw _privateConstructorUsedError;
  int get total => throw _privateConstructorUsedError;
  int get currentPage => throw _privateConstructorUsedError;
  int get lastPage => throw _privateConstructorUsedError;

  /// Serializes this PaymentListResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PaymentListResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PaymentListResponseCopyWith<PaymentListResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PaymentListResponseCopyWith<$Res> {
  factory $PaymentListResponseCopyWith(
          PaymentListResponse value, $Res Function(PaymentListResponse) then) =
      _$PaymentListResponseCopyWithImpl<$Res, PaymentListResponse>;
  @useResult
  $Res call({List<Payment> data, int total, int currentPage, int lastPage});
}

/// @nodoc
class _$PaymentListResponseCopyWithImpl<$Res, $Val extends PaymentListResponse>
    implements $PaymentListResponseCopyWith<$Res> {
  _$PaymentListResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PaymentListResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = null,
    Object? total = null,
    Object? currentPage = null,
    Object? lastPage = null,
  }) {
    return _then(_value.copyWith(
      data: null == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as List<Payment>,
      total: null == total
          ? _value.total
          : total // ignore: cast_nullable_to_non_nullable
              as int,
      currentPage: null == currentPage
          ? _value.currentPage
          : currentPage // ignore: cast_nullable_to_non_nullable
              as int,
      lastPage: null == lastPage
          ? _value.lastPage
          : lastPage // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PaymentListResponseImplCopyWith<$Res>
    implements $PaymentListResponseCopyWith<$Res> {
  factory _$$PaymentListResponseImplCopyWith(_$PaymentListResponseImpl value,
          $Res Function(_$PaymentListResponseImpl) then) =
      __$$PaymentListResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<Payment> data, int total, int currentPage, int lastPage});
}

/// @nodoc
class __$$PaymentListResponseImplCopyWithImpl<$Res>
    extends _$PaymentListResponseCopyWithImpl<$Res, _$PaymentListResponseImpl>
    implements _$$PaymentListResponseImplCopyWith<$Res> {
  __$$PaymentListResponseImplCopyWithImpl(_$PaymentListResponseImpl _value,
      $Res Function(_$PaymentListResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of PaymentListResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = null,
    Object? total = null,
    Object? currentPage = null,
    Object? lastPage = null,
  }) {
    return _then(_$PaymentListResponseImpl(
      data: null == data
          ? _value._data
          : data // ignore: cast_nullable_to_non_nullable
              as List<Payment>,
      total: null == total
          ? _value.total
          : total // ignore: cast_nullable_to_non_nullable
              as int,
      currentPage: null == currentPage
          ? _value.currentPage
          : currentPage // ignore: cast_nullable_to_non_nullable
              as int,
      lastPage: null == lastPage
          ? _value.lastPage
          : lastPage // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PaymentListResponseImpl implements _PaymentListResponse {
  const _$PaymentListResponseImpl(
      {required final List<Payment> data,
      required this.total,
      required this.currentPage,
      required this.lastPage})
      : _data = data;

  factory _$PaymentListResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$PaymentListResponseImplFromJson(json);

  final List<Payment> _data;
  @override
  List<Payment> get data {
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_data);
  }

  @override
  final int total;
  @override
  final int currentPage;
  @override
  final int lastPage;

  @override
  String toString() {
    return 'PaymentListResponse(data: $data, total: $total, currentPage: $currentPage, lastPage: $lastPage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PaymentListResponseImpl &&
            const DeepCollectionEquality().equals(other._data, _data) &&
            (identical(other.total, total) || other.total == total) &&
            (identical(other.currentPage, currentPage) ||
                other.currentPage == currentPage) &&
            (identical(other.lastPage, lastPage) ||
                other.lastPage == lastPage));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType,
      const DeepCollectionEquality().hash(_data), total, currentPage, lastPage);

  /// Create a copy of PaymentListResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PaymentListResponseImplCopyWith<_$PaymentListResponseImpl> get copyWith =>
      __$$PaymentListResponseImplCopyWithImpl<_$PaymentListResponseImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PaymentListResponseImplToJson(
      this,
    );
  }
}

abstract class _PaymentListResponse implements PaymentListResponse {
  const factory _PaymentListResponse(
      {required final List<Payment> data,
      required final int total,
      required final int currentPage,
      required final int lastPage}) = _$PaymentListResponseImpl;

  factory _PaymentListResponse.fromJson(Map<String, dynamic> json) =
      _$PaymentListResponseImpl.fromJson;

  @override
  List<Payment> get data;
  @override
  int get total;
  @override
  int get currentPage;
  @override
  int get lastPage;

  /// Create a copy of PaymentListResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PaymentListResponseImplCopyWith<_$PaymentListResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
