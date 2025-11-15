import 'dart:io';
import '../../../core/api/api_client.dart';
import '../../../core/api/api_endpoints.dart';
import '../../../core/models/water_meter.dart';

class WaterMeterRepository {
  final ApiClient _apiClient;

  WaterMeterRepository(this._apiClient);

  Future<List<WaterMeter>> getWaterMeters({
    int page = 1,
    int limit = 20,
    String? search,
  }) async {
    final response = await _apiClient.get(
      ApiEndpoints.waterMeters,
      queryParameters: {
        'page': page,
        'limit': limit,
        if (search != null && search.isNotEmpty) 'search': search,
      },
    );

    if (response.data['data'] is List) {
      return (response.data['data'] as List)
          .map((e) => WaterMeter.fromJson(e))
          .toList();
    }

    return [];
  }

  Future<WaterMeter> getWaterMeterDetail(int id) async {
    final response = await _apiClient.get(ApiEndpoints.waterMeterDetail(id));
    return WaterMeter.fromJson(response.data);
  }

  Future<List<MeterReading>> getMeterReadings(int meterId) async {
    final response = await _apiClient.get(ApiEndpoints.waterMeterReadings(meterId));

    if (response.data is List) {
      return (response.data as List)
          .map((e) => MeterReading.fromJson(e))
          .toList();
    }

    return [];
  }

  Future<MeterReading> addReading({
    required int meterId,
    required double reading,
    File? photo,
    String? notes,
  }) async {
    Map<String, dynamic> data = {
      'reading': reading,
      if (notes != null && notes.isNotEmpty) 'notes': notes,
    };

    if (photo != null) {
      final response = await _apiClient.uploadFile(
        ApiEndpoints.addReading(meterId),
        photo,
        data: data,
        fieldName: 'photo',
      );
      return MeterReading.fromJson(response.data);
    } else {
      final response = await _apiClient.post(
        ApiEndpoints.addReading(meterId),
        data: data,
      );
      return MeterReading.fromJson(response.data);
    }
  }
}
