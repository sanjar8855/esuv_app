// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dashboard_stats.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

DashboardStats _$DashboardStatsFromJson(Map<String, dynamic> json) {
  return _DashboardStats.fromJson(json);
}

/// @nodoc
mixin _$DashboardStats {
  int get totalCustomers => throw _privateConstructorUsedError;
  int get activeCustomers => throw _privateConstructorUsedError;
  int get todayPayments => throw _privateConstructorUsedError;
  int get todaySum => throw _privateConstructorUsedError;
  int get totalDebt => throw _privateConstructorUsedError;
  int get currentTariff => throw _privateConstructorUsedError;
  List<Payment> get recentPayments => throw _privateConstructorUsedError;

  /// Serializes this DashboardStats to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DashboardStats
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DashboardStatsCopyWith<DashboardStats> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DashboardStatsCopyWith<$Res> {
  factory $DashboardStatsCopyWith(
          DashboardStats value, $Res Function(DashboardStats) then) =
      _$DashboardStatsCopyWithImpl<$Res, DashboardStats>;
  @useResult
  $Res call(
      {int totalCustomers,
      int activeCustomers,
      int todayPayments,
      int todaySum,
      int totalDebt,
      int currentTariff,
      List<Payment> recentPayments});
}

/// @nodoc
class _$DashboardStatsCopyWithImpl<$Res, $Val extends DashboardStats>
    implements $DashboardStatsCopyWith<$Res> {
  _$DashboardStatsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DashboardStats
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalCustomers = null,
    Object? activeCustomers = null,
    Object? todayPayments = null,
    Object? todaySum = null,
    Object? totalDebt = null,
    Object? currentTariff = null,
    Object? recentPayments = null,
  }) {
    return _then(_value.copyWith(
      totalCustomers: null == totalCustomers
          ? _value.totalCustomers
          : totalCustomers // ignore: cast_nullable_to_non_nullable
              as int,
      activeCustomers: null == activeCustomers
          ? _value.activeCustomers
          : activeCustomers // ignore: cast_nullable_to_non_nullable
              as int,
      todayPayments: null == todayPayments
          ? _value.todayPayments
          : todayPayments // ignore: cast_nullable_to_non_nullable
              as int,
      todaySum: null == todaySum
          ? _value.todaySum
          : todaySum // ignore: cast_nullable_to_non_nullable
              as int,
      totalDebt: null == totalDebt
          ? _value.totalDebt
          : totalDebt // ignore: cast_nullable_to_non_nullable
              as int,
      currentTariff: null == currentTariff
          ? _value.currentTariff
          : currentTariff // ignore: cast_nullable_to_non_nullable
              as int,
      recentPayments: null == recentPayments
          ? _value.recentPayments
          : recentPayments // ignore: cast_nullable_to_non_nullable
              as List<Payment>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DashboardStatsImplCopyWith<$Res>
    implements $DashboardStatsCopyWith<$Res> {
  factory _$$DashboardStatsImplCopyWith(_$DashboardStatsImpl value,
          $Res Function(_$DashboardStatsImpl) then) =
      __$$DashboardStatsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int totalCustomers,
      int activeCustomers,
      int todayPayments,
      int todaySum,
      int totalDebt,
      int currentTariff,
      List<Payment> recentPayments});
}

/// @nodoc
class __$$DashboardStatsImplCopyWithImpl<$Res>
    extends _$DashboardStatsCopyWithImpl<$Res, _$DashboardStatsImpl>
    implements _$$DashboardStatsImplCopyWith<$Res> {
  __$$DashboardStatsImplCopyWithImpl(
      _$DashboardStatsImpl _value, $Res Function(_$DashboardStatsImpl) _then)
      : super(_value, _then);

  /// Create a copy of DashboardStats
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totalCustomers = null,
    Object? activeCustomers = null,
    Object? todayPayments = null,
    Object? todaySum = null,
    Object? totalDebt = null,
    Object? currentTariff = null,
    Object? recentPayments = null,
  }) {
    return _then(_$DashboardStatsImpl(
      totalCustomers: null == totalCustomers
          ? _value.totalCustomers
          : totalCustomers // ignore: cast_nullable_to_non_nullable
              as int,
      activeCustomers: null == activeCustomers
          ? _value.activeCustomers
          : activeCustomers // ignore: cast_nullable_to_non_nullable
              as int,
      todayPayments: null == todayPayments
          ? _value.todayPayments
          : todayPayments // ignore: cast_nullable_to_non_nullable
              as int,
      todaySum: null == todaySum
          ? _value.todaySum
          : todaySum // ignore: cast_nullable_to_non_nullable
              as int,
      totalDebt: null == totalDebt
          ? _value.totalDebt
          : totalDebt // ignore: cast_nullable_to_non_nullable
              as int,
      currentTariff: null == currentTariff
          ? _value.currentTariff
          : currentTariff // ignore: cast_nullable_to_non_nullable
              as int,
      recentPayments: null == recentPayments
          ? _value._recentPayments
          : recentPayments // ignore: cast_nullable_to_non_nullable
              as List<Payment>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DashboardStatsImpl implements _DashboardStats {
  const _$DashboardStatsImpl(
      {required this.totalCustomers,
      required this.activeCustomers,
      required this.todayPayments,
      required this.todaySum,
      required this.totalDebt,
      required this.currentTariff,
      required final List<Payment> recentPayments})
      : _recentPayments = recentPayments;

  factory _$DashboardStatsImpl.fromJson(Map<String, dynamic> json) =>
      _$$DashboardStatsImplFromJson(json);

  @override
  final int totalCustomers;
  @override
  final int activeCustomers;
  @override
  final int todayPayments;
  @override
  final int todaySum;
  @override
  final int totalDebt;
  @override
  final int currentTariff;
  final List<Payment> _recentPayments;
  @override
  List<Payment> get recentPayments {
    if (_recentPayments is EqualUnmodifiableListView) return _recentPayments;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_recentPayments);
  }

  @override
  String toString() {
    return 'DashboardStats(totalCustomers: $totalCustomers, activeCustomers: $activeCustomers, todayPayments: $todayPayments, todaySum: $todaySum, totalDebt: $totalDebt, currentTariff: $currentTariff, recentPayments: $recentPayments)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DashboardStatsImpl &&
            (identical(other.totalCustomers, totalCustomers) ||
                other.totalCustomers == totalCustomers) &&
            (identical(other.activeCustomers, activeCustomers) ||
                other.activeCustomers == activeCustomers) &&
            (identical(other.todayPayments, todayPayments) ||
                other.todayPayments == todayPayments) &&
            (identical(other.todaySum, todaySum) ||
                other.todaySum == todaySum) &&
            (identical(other.totalDebt, totalDebt) ||
                other.totalDebt == totalDebt) &&
            (identical(other.currentTariff, currentTariff) ||
                other.currentTariff == currentTariff) &&
            const DeepCollectionEquality()
                .equals(other._recentPayments, _recentPayments));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      totalCustomers,
      activeCustomers,
      todayPayments,
      todaySum,
      totalDebt,
      currentTariff,
      const DeepCollectionEquality().hash(_recentPayments));

  /// Create a copy of DashboardStats
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DashboardStatsImplCopyWith<_$DashboardStatsImpl> get copyWith =>
      __$$DashboardStatsImplCopyWithImpl<_$DashboardStatsImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DashboardStatsImplToJson(
      this,
    );
  }
}

abstract class _DashboardStats implements DashboardStats {
  const factory _DashboardStats(
      {required final int totalCustomers,
      required final int activeCustomers,
      required final int todayPayments,
      required final int todaySum,
      required final int totalDebt,
      required final int currentTariff,
      required final List<Payment> recentPayments}) = _$DashboardStatsImpl;

  factory _DashboardStats.fromJson(Map<String, dynamic> json) =
      _$DashboardStatsImpl.fromJson;

  @override
  int get totalCustomers;
  @override
  int get activeCustomers;
  @override
  int get todayPayments;
  @override
  int get todaySum;
  @override
  int get totalDebt;
  @override
  int get currentTariff;
  @override
  List<Payment> get recentPayments;

  /// Create a copy of DashboardStats
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DashboardStatsImplCopyWith<_$DashboardStatsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
