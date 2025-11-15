import 'package:freezed_annotation/freezed_annotation.dart';
import 'payment.dart';

part 'dashboard_stats.freezed.dart';
part 'dashboard_stats.g.dart';

@freezed
class DashboardStats with _$DashboardStats {
  const factory DashboardStats({
    required int totalCustomers,
    required int activeCustomers,
    required int todayPayments,
    required int todaySum,
    required int totalDebt,
    required int currentTariff,
    required List<Payment> recentPayments,
  }) = _DashboardStats;

  factory DashboardStats.fromJson(Map<String, dynamic> json) =>
      _$DashboardStatsFromJson(json);
}
