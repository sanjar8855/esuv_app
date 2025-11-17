import 'package:freezed_annotation/freezed_annotation.dart';

part 'customer.freezed.dart';
part 'customer.g.dart';

@freezed
class Customer with _$Customer {
  const factory Customer({
    required int id,
    required String name,
    String? phone,
    required String address,
    required int balance,
    @JsonKey(name: 'account_number') required String accountNumber,
    @JsonKey(name: 'has_water_meter') required bool hasWaterMeter,
    @JsonKey(name: 'family_members') int? familyMembers,
    @JsonKey(name: 'is_active') required bool isActive,
    @JsonKey(name: 'street_name') String? streetName,
    @JsonKey(name: 'neighborhood_name') String? neighborhoodName,
    @JsonKey(name: 'city_name') String? cityName,
    String? notes,
    @JsonKey(name: 'created_at') DateTime? createdAt,
    @JsonKey(name: 'updated_at') DateTime? updatedAt,
  }) = _Customer;

  factory Customer.fromJson(Map<String, dynamic> json) =>
      _$CustomerFromJson(json);
}

@freezed
class CustomerListResponse with _$CustomerListResponse {
  const factory CustomerListResponse({
    required List<Customer> data,
    required int total,
    required int currentPage,
    required int lastPage,
  }) = _CustomerListResponse;

  factory CustomerListResponse.fromJson(Map<String, dynamic> json) =>
      _$CustomerListResponseFromJson(json);
}
