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
    required String accountNumber,
    required bool hasWaterMeter,
    int? familyMembers,
    required bool isActive,
    String? streetName,
    String? neighborhoodName,
    String? notes,
    DateTime? createdAt,
    DateTime? updatedAt,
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
