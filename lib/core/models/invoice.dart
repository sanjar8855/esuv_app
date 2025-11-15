import 'package:freezed_annotation/freezed_annotation.dart';

part 'invoice.freezed.dart';
part 'invoice.g.dart';

@freezed
class Invoice with _$Invoice {
  const factory Invoice({
    required int id,
    required int customerId,
    required String customerName,
    required String invoiceNumber,
    required int amount,
    required int paidAmount,
    required int balance,
    required DateTime issueDate,
    required DateTime dueDate,
    required String status,
    int? waterConsumption,
    int? tariff,
    DateTime? paidAt,
    DateTime? createdAt,
  }) = _Invoice;

  factory Invoice.fromJson(Map<String, dynamic> json) =>
      _$InvoiceFromJson(json);
}

@freezed
class InvoiceListResponse with _$InvoiceListResponse {
  const factory InvoiceListResponse({
    required List<Invoice> data,
    required int total,
    required int currentPage,
    required int lastPage,
  }) = _InvoiceListResponse;

  factory InvoiceListResponse.fromJson(Map<String, dynamic> json) =>
      _$InvoiceListResponseFromJson(json);
}
