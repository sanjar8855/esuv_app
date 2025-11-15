import 'package:freezed_annotation/freezed_annotation.dart';

part 'payment.freezed.dart';
part 'payment.g.dart';

@freezed
class Payment with _$Payment {
  const factory Payment({
    required int id,
    required int customerId,
    required String customerName,
    required int amount,
    required DateTime paymentDate,
    required String paymentMethod,
    required String status,
    required bool confirmed,
    int? invoiceId,
    String? receiptNumber,
    String? notes,
    int? confirmedBy,
    DateTime? confirmedAt,
    DateTime? createdAt,
  }) = _Payment;

  factory Payment.fromJson(Map<String, dynamic> json) =>
      _$PaymentFromJson(json);
}

@freezed
class PaymentListResponse with _$PaymentListResponse {
  const factory PaymentListResponse({
    required List<Payment> data,
    required int total,
    required int currentPage,
    required int lastPage,
  }) = _PaymentListResponse;

  factory PaymentListResponse.fromJson(Map<String, dynamic> json) =>
      _$PaymentListResponseFromJson(json);
}
