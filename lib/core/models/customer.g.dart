// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'customer.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CustomerImpl _$$CustomerImplFromJson(Map<String, dynamic> json) =>
    _$CustomerImpl(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      phone: json['phone'] as String?,
      address: json['address'] as String,
      balance: (json['balance'] as num).toInt(),
      accountNumber: json['account_number'] as String,
      hasWaterMeter: json['has_water_meter'] as bool,
      familyMembers: (json['family_members'] as num?)?.toInt(),
      isActive: json['is_active'] as bool,
      streetName: json['street_name'] as String?,
      neighborhoodName: json['neighborhood_name'] as String?,
      cityName: json['city_name'] as String?,
      notes: json['notes'] as String?,
      createdAt: json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String),
    );

Map<String, dynamic> _$$CustomerImplToJson(_$CustomerImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'phone': instance.phone,
      'address': instance.address,
      'balance': instance.balance,
      'account_number': instance.accountNumber,
      'has_water_meter': instance.hasWaterMeter,
      'family_members': instance.familyMembers,
      'is_active': instance.isActive,
      'street_name': instance.streetName,
      'neighborhood_name': instance.neighborhoodName,
      'city_name': instance.cityName,
      'notes': instance.notes,
      'created_at': instance.createdAt?.toIso8601String(),
      'updated_at': instance.updatedAt?.toIso8601String(),
    };

_$CustomerListResponseImpl _$$CustomerListResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$CustomerListResponseImpl(
      data: (json['data'] as List<dynamic>)
          .map((e) => Customer.fromJson(e as Map<String, dynamic>))
          .toList(),
      total: (json['total'] as num).toInt(),
      currentPage: (json['currentPage'] as num).toInt(),
      lastPage: (json['lastPage'] as num).toInt(),
    );

Map<String, dynamic> _$$CustomerListResponseImplToJson(
        _$CustomerListResponseImpl instance) =>
    <String, dynamic>{
      'data': instance.data,
      'total': instance.total,
      'currentPage': instance.currentPage,
      'lastPage': instance.lastPage,
    };
