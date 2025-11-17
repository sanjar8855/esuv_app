// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dashboard_stats.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DashboardStatsImpl _$$DashboardStatsImplFromJson(Map<String, dynamic> json) =>
    _$DashboardStatsImpl(
      totalCustomers: (json['totalCustomers'] as num).toInt(),
      activeCustomers: (json['activeCustomers'] as num).toInt(),
      todayPayments: (json['todayPayments'] as num).toInt(),
      todaySum: (json['todaySum'] as num).toInt(),
      totalDebt: (json['totalDebt'] as num).toInt(),
      currentTariff: (json['currentTariff'] as num).toInt(),
      recentPayments: (json['recentPayments'] as List<dynamic>)
          .map((e) => Payment.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$DashboardStatsImplToJson(
        _$DashboardStatsImpl instance) =>
    <String, dynamic>{
      'totalCustomers': instance.totalCustomers,
      'activeCustomers': instance.activeCustomers,
      'todayPayments': instance.todayPayments,
      'todaySum': instance.todaySum,
      'totalDebt': instance.totalDebt,
      'currentTariff': instance.currentTariff,
      'recentPayments': instance.recentPayments,
    };
