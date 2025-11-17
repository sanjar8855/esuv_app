// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'water_meter.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$WaterMeterImpl _$$WaterMeterImplFromJson(Map<String, dynamic> json) =>
    _$WaterMeterImpl(
      id: (json['id'] as num).toInt(),
      customerId: (json['customerId'] as num).toInt(),
      customerName: json['customerName'] as String,
      meterNumber: json['meterNumber'] as String,
      status: json['status'] as String,
      currentReading: (json['currentReading'] as num).toDouble(),
      previousReading: (json['previousReading'] as num).toDouble(),
      lastReadingDate: json['lastReadingDate'] == null
          ? null
          : DateTime.parse(json['lastReadingDate'] as String),
      installedAt: json['installedAt'] == null
          ? null
          : DateTime.parse(json['installedAt'] as String),
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
    );

Map<String, dynamic> _$$WaterMeterImplToJson(_$WaterMeterImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'customerId': instance.customerId,
      'customerName': instance.customerName,
      'meterNumber': instance.meterNumber,
      'status': instance.status,
      'currentReading': instance.currentReading,
      'previousReading': instance.previousReading,
      'lastReadingDate': instance.lastReadingDate?.toIso8601String(),
      'installedAt': instance.installedAt?.toIso8601String(),
      'createdAt': instance.createdAt?.toIso8601String(),
    };

_$MeterReadingImpl _$$MeterReadingImplFromJson(Map<String, dynamic> json) =>
    _$MeterReadingImpl(
      id: (json['id'] as num).toInt(),
      meterId: (json['meterId'] as num).toInt(),
      reading: (json['reading'] as num).toDouble(),
      consumption: (json['consumption'] as num).toDouble(),
      readingDate: DateTime.parse(json['readingDate'] as String),
      photoUrl: json['photoUrl'] as String?,
      notes: json['notes'] as String?,
      recordedBy: (json['recordedBy'] as num?)?.toInt(),
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
    );

Map<String, dynamic> _$$MeterReadingImplToJson(_$MeterReadingImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'meterId': instance.meterId,
      'reading': instance.reading,
      'consumption': instance.consumption,
      'readingDate': instance.readingDate.toIso8601String(),
      'photoUrl': instance.photoUrl,
      'notes': instance.notes,
      'recordedBy': instance.recordedBy,
      'createdAt': instance.createdAt?.toIso8601String(),
    };
