// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'invoice.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Invoice _$InvoiceFromJson(Map<String, dynamic> json) {
  return _Invoice.fromJson(json);
}

/// @nodoc
mixin _$Invoice {
  int get id => throw _privateConstructorUsedError;
  int get customerId => throw _privateConstructorUsedError;
  String get customerName => throw _privateConstructorUsedError;
  String get invoiceNumber => throw _privateConstructorUsedError;
  int get amount => throw _privateConstructorUsedError;
  int get paidAmount => throw _privateConstructorUsedError;
  int get balance => throw _privateConstructorUsedError;
  DateTime get issueDate => throw _privateConstructorUsedError;
  DateTime get dueDate => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  int? get waterConsumption => throw _privateConstructorUsedError;
  int? get tariff => throw _privateConstructorUsedError;
  DateTime? get paidAt => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;

  /// Serializes this Invoice to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Invoice
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $InvoiceCopyWith<Invoice> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InvoiceCopyWith<$Res> {
  factory $InvoiceCopyWith(Invoice value, $Res Function(Invoice) then) =
      _$InvoiceCopyWithImpl<$Res, Invoice>;
  @useResult
  $Res call(
      {int id,
      int customerId,
      String customerName,
      String invoiceNumber,
      int amount,
      int paidAmount,
      int balance,
      DateTime issueDate,
      DateTime dueDate,
      String status,
      int? waterConsumption,
      int? tariff,
      DateTime? paidAt,
      DateTime? createdAt});
}

/// @nodoc
class _$InvoiceCopyWithImpl<$Res, $Val extends Invoice>
    implements $InvoiceCopyWith<$Res> {
  _$InvoiceCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Invoice
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? customerId = null,
    Object? customerName = null,
    Object? invoiceNumber = null,
    Object? amount = null,
    Object? paidAmount = null,
    Object? balance = null,
    Object? issueDate = null,
    Object? dueDate = null,
    Object? status = null,
    Object? waterConsumption = freezed,
    Object? tariff = freezed,
    Object? paidAt = freezed,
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
      invoiceNumber: null == invoiceNumber
          ? _value.invoiceNumber
          : invoiceNumber // ignore: cast_nullable_to_non_nullable
              as String,
      amount: null == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as int,
      paidAmount: null == paidAmount
          ? _value.paidAmount
          : paidAmount // ignore: cast_nullable_to_non_nullable
              as int,
      balance: null == balance
          ? _value.balance
          : balance // ignore: cast_nullable_to_non_nullable
              as int,
      issueDate: null == issueDate
          ? _value.issueDate
          : issueDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      dueDate: null == dueDate
          ? _value.dueDate
          : dueDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      waterConsumption: freezed == waterConsumption
          ? _value.waterConsumption
          : waterConsumption // ignore: cast_nullable_to_non_nullable
              as int?,
      tariff: freezed == tariff
          ? _value.tariff
          : tariff // ignore: cast_nullable_to_non_nullable
              as int?,
      paidAt: freezed == paidAt
          ? _value.paidAt
          : paidAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$InvoiceImplCopyWith<$Res> implements $InvoiceCopyWith<$Res> {
  factory _$$InvoiceImplCopyWith(
          _$InvoiceImpl value, $Res Function(_$InvoiceImpl) then) =
      __$$InvoiceImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      int customerId,
      String customerName,
      String invoiceNumber,
      int amount,
      int paidAmount,
      int balance,
      DateTime issueDate,
      DateTime dueDate,
      String status,
      int? waterConsumption,
      int? tariff,
      DateTime? paidAt,
      DateTime? createdAt});
}

/// @nodoc
class __$$InvoiceImplCopyWithImpl<$Res>
    extends _$InvoiceCopyWithImpl<$Res, _$InvoiceImpl>
    implements _$$InvoiceImplCopyWith<$Res> {
  __$$InvoiceImplCopyWithImpl(
      _$InvoiceImpl _value, $Res Function(_$InvoiceImpl) _then)
      : super(_value, _then);

  /// Create a copy of Invoice
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? customerId = null,
    Object? customerName = null,
    Object? invoiceNumber = null,
    Object? amount = null,
    Object? paidAmount = null,
    Object? balance = null,
    Object? issueDate = null,
    Object? dueDate = null,
    Object? status = null,
    Object? waterConsumption = freezed,
    Object? tariff = freezed,
    Object? paidAt = freezed,
    Object? createdAt = freezed,
  }) {
    return _then(_$InvoiceImpl(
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
      invoiceNumber: null == invoiceNumber
          ? _value.invoiceNumber
          : invoiceNumber // ignore: cast_nullable_to_non_nullable
              as String,
      amount: null == amount
          ? _value.amount
          : amount // ignore: cast_nullable_to_non_nullable
              as int,
      paidAmount: null == paidAmount
          ? _value.paidAmount
          : paidAmount // ignore: cast_nullable_to_non_nullable
              as int,
      balance: null == balance
          ? _value.balance
          : balance // ignore: cast_nullable_to_non_nullable
              as int,
      issueDate: null == issueDate
          ? _value.issueDate
          : issueDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      dueDate: null == dueDate
          ? _value.dueDate
          : dueDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      waterConsumption: freezed == waterConsumption
          ? _value.waterConsumption
          : waterConsumption // ignore: cast_nullable_to_non_nullable
              as int?,
      tariff: freezed == tariff
          ? _value.tariff
          : tariff // ignore: cast_nullable_to_non_nullable
              as int?,
      paidAt: freezed == paidAt
          ? _value.paidAt
          : paidAt // ignore: cast_nullable_to_non_nullable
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
class _$InvoiceImpl implements _Invoice {
  const _$InvoiceImpl(
      {required this.id,
      required this.customerId,
      required this.customerName,
      required this.invoiceNumber,
      required this.amount,
      required this.paidAmount,
      required this.balance,
      required this.issueDate,
      required this.dueDate,
      required this.status,
      this.waterConsumption,
      this.tariff,
      this.paidAt,
      this.createdAt});

  factory _$InvoiceImpl.fromJson(Map<String, dynamic> json) =>
      _$$InvoiceImplFromJson(json);

  @override
  final int id;
  @override
  final int customerId;
  @override
  final String customerName;
  @override
  final String invoiceNumber;
  @override
  final int amount;
  @override
  final int paidAmount;
  @override
  final int balance;
  @override
  final DateTime issueDate;
  @override
  final DateTime dueDate;
  @override
  final String status;
  @override
  final int? waterConsumption;
  @override
  final int? tariff;
  @override
  final DateTime? paidAt;
  @override
  final DateTime? createdAt;

  @override
  String toString() {
    return 'Invoice(id: $id, customerId: $customerId, customerName: $customerName, invoiceNumber: $invoiceNumber, amount: $amount, paidAmount: $paidAmount, balance: $balance, issueDate: $issueDate, dueDate: $dueDate, status: $status, waterConsumption: $waterConsumption, tariff: $tariff, paidAt: $paidAt, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InvoiceImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.customerId, customerId) ||
                other.customerId == customerId) &&
            (identical(other.customerName, customerName) ||
                other.customerName == customerName) &&
            (identical(other.invoiceNumber, invoiceNumber) ||
                other.invoiceNumber == invoiceNumber) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.paidAmount, paidAmount) ||
                other.paidAmount == paidAmount) &&
            (identical(other.balance, balance) || other.balance == balance) &&
            (identical(other.issueDate, issueDate) ||
                other.issueDate == issueDate) &&
            (identical(other.dueDate, dueDate) || other.dueDate == dueDate) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.waterConsumption, waterConsumption) ||
                other.waterConsumption == waterConsumption) &&
            (identical(other.tariff, tariff) || other.tariff == tariff) &&
            (identical(other.paidAt, paidAt) || other.paidAt == paidAt) &&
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
      invoiceNumber,
      amount,
      paidAmount,
      balance,
      issueDate,
      dueDate,
      status,
      waterConsumption,
      tariff,
      paidAt,
      createdAt);

  /// Create a copy of Invoice
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$InvoiceImplCopyWith<_$InvoiceImpl> get copyWith =>
      __$$InvoiceImplCopyWithImpl<_$InvoiceImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$InvoiceImplToJson(
      this,
    );
  }
}

abstract class _Invoice implements Invoice {
  const factory _Invoice(
      {required final int id,
      required final int customerId,
      required final String customerName,
      required final String invoiceNumber,
      required final int amount,
      required final int paidAmount,
      required final int balance,
      required final DateTime issueDate,
      required final DateTime dueDate,
      required final String status,
      final int? waterConsumption,
      final int? tariff,
      final DateTime? paidAt,
      final DateTime? createdAt}) = _$InvoiceImpl;

  factory _Invoice.fromJson(Map<String, dynamic> json) = _$InvoiceImpl.fromJson;

  @override
  int get id;
  @override
  int get customerId;
  @override
  String get customerName;
  @override
  String get invoiceNumber;
  @override
  int get amount;
  @override
  int get paidAmount;
  @override
  int get balance;
  @override
  DateTime get issueDate;
  @override
  DateTime get dueDate;
  @override
  String get status;
  @override
  int? get waterConsumption;
  @override
  int? get tariff;
  @override
  DateTime? get paidAt;
  @override
  DateTime? get createdAt;

  /// Create a copy of Invoice
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$InvoiceImplCopyWith<_$InvoiceImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

InvoiceListResponse _$InvoiceListResponseFromJson(Map<String, dynamic> json) {
  return _InvoiceListResponse.fromJson(json);
}

/// @nodoc
mixin _$InvoiceListResponse {
  List<Invoice> get data => throw _privateConstructorUsedError;
  int get total => throw _privateConstructorUsedError;
  int get currentPage => throw _privateConstructorUsedError;
  int get lastPage => throw _privateConstructorUsedError;

  /// Serializes this InvoiceListResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of InvoiceListResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $InvoiceListResponseCopyWith<InvoiceListResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $InvoiceListResponseCopyWith<$Res> {
  factory $InvoiceListResponseCopyWith(
          InvoiceListResponse value, $Res Function(InvoiceListResponse) then) =
      _$InvoiceListResponseCopyWithImpl<$Res, InvoiceListResponse>;
  @useResult
  $Res call({List<Invoice> data, int total, int currentPage, int lastPage});
}

/// @nodoc
class _$InvoiceListResponseCopyWithImpl<$Res, $Val extends InvoiceListResponse>
    implements $InvoiceListResponseCopyWith<$Res> {
  _$InvoiceListResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of InvoiceListResponse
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
              as List<Invoice>,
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
abstract class _$$InvoiceListResponseImplCopyWith<$Res>
    implements $InvoiceListResponseCopyWith<$Res> {
  factory _$$InvoiceListResponseImplCopyWith(_$InvoiceListResponseImpl value,
          $Res Function(_$InvoiceListResponseImpl) then) =
      __$$InvoiceListResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<Invoice> data, int total, int currentPage, int lastPage});
}

/// @nodoc
class __$$InvoiceListResponseImplCopyWithImpl<$Res>
    extends _$InvoiceListResponseCopyWithImpl<$Res, _$InvoiceListResponseImpl>
    implements _$$InvoiceListResponseImplCopyWith<$Res> {
  __$$InvoiceListResponseImplCopyWithImpl(_$InvoiceListResponseImpl _value,
      $Res Function(_$InvoiceListResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of InvoiceListResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = null,
    Object? total = null,
    Object? currentPage = null,
    Object? lastPage = null,
  }) {
    return _then(_$InvoiceListResponseImpl(
      data: null == data
          ? _value._data
          : data // ignore: cast_nullable_to_non_nullable
              as List<Invoice>,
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
class _$InvoiceListResponseImpl implements _InvoiceListResponse {
  const _$InvoiceListResponseImpl(
      {required final List<Invoice> data,
      required this.total,
      required this.currentPage,
      required this.lastPage})
      : _data = data;

  factory _$InvoiceListResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$InvoiceListResponseImplFromJson(json);

  final List<Invoice> _data;
  @override
  List<Invoice> get data {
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
    return 'InvoiceListResponse(data: $data, total: $total, currentPage: $currentPage, lastPage: $lastPage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$InvoiceListResponseImpl &&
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

  /// Create a copy of InvoiceListResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$InvoiceListResponseImplCopyWith<_$InvoiceListResponseImpl> get copyWith =>
      __$$InvoiceListResponseImplCopyWithImpl<_$InvoiceListResponseImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$InvoiceListResponseImplToJson(
      this,
    );
  }
}

abstract class _InvoiceListResponse implements InvoiceListResponse {
  const factory _InvoiceListResponse(
      {required final List<Invoice> data,
      required final int total,
      required final int currentPage,
      required final int lastPage}) = _$InvoiceListResponseImpl;

  factory _InvoiceListResponse.fromJson(Map<String, dynamic> json) =
      _$InvoiceListResponseImpl.fromJson;

  @override
  List<Invoice> get data;
  @override
  int get total;
  @override
  int get currentPage;
  @override
  int get lastPage;

  /// Create a copy of InvoiceListResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$InvoiceListResponseImplCopyWith<_$InvoiceListResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
