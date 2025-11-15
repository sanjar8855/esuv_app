import 'package:freezed_annotation/freezed_annotation.dart';

part 'water_meter.freezed.dart';
part 'water_meter.g.dart';

@freezed
class WaterMeter with _$WaterMeter {
  const factory WaterMeter({
    required int id,
    required int customerId,
    required String customerName,
    required String meterNumber,
    required String status,
    required double currentReading,
    required double previousReading,
    DateTime? lastReadingDate,
    DateTime? installedAt,
    DateTime? createdAt,
  }) = _WaterMeter;

  factory WaterMeter.fromJson(Map<String, dynamic> json) =>
      _$WaterMeterFromJson(json);
}

@freezed
class MeterReading with _$MeterReading {
  const factory MeterReading({
    required int id,
    required int meterId,
    required double reading,
    required double consumption,
    required DateTime readingDate,
    String? photoUrl,
    String? notes,
    int? recordedBy,
    DateTime? createdAt,
  }) = _MeterReading;

  factory MeterReading.fromJson(Map<String, dynamic> json) =>
      _$MeterReadingFromJson(json);
}
