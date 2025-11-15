import '../../../core/api/api_client.dart';
import '../../../core/api/api_endpoints.dart';
import '../../../core/models/dashboard_stats.dart';

class DashboardRepository {
  final ApiClient _apiClient;

  DashboardRepository(this._apiClient);

  Future<DashboardStats> getDashboardStats() async {
    final response = await _apiClient.get(ApiEndpoints.dashboardStats);
    return DashboardStats.fromJson(response.data);
  }
}
