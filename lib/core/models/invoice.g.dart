// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'invoice.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$InvoiceImpl _$$InvoiceImplFromJson(Map<String, dynamic> json) =>
    _$InvoiceImpl(
      id: (json['id'] as num).toInt(),
      customerId: (json['customerId'] as num).toInt(),
      customerName: json['customerName'] as String,
      invoiceNumber: json['invoiceNumber'] as String,
      amount: (json['amount'] as num).toInt(),
      paidAmount: (json['paidAmount'] as num).toInt(),
      balance: (json['balance'] as num).toInt(),
      issueDate: DateTime.parse(json['issueDate'] as String),
      dueDate: DateTime.parse(json['dueDate'] as String),
      status: json['status'] as String,
      waterConsumption: (json['waterConsumption'] as num?)?.toInt(),
      tariff: (json['tariff'] as num?)?.toInt(),
      paidAt: json['paidAt'] == null
          ? null
          : DateTime.parse(json['paidAt'] as String),
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
    );

Map<String, dynamic> _$$InvoiceImplToJson(_$InvoiceImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'customerId': instance.customerId,
      'customerName': instance.customerName,
      'invoiceNumber': instance.invoiceNumber,
      'amount': instance.amount,
      'paidAmount': instance.paidAmount,
      'balance': instance.balance,
      'issueDate': instance.issueDate.toIso8601String(),
      'dueDate': instance.dueDate.toIso8601String(),
      'status': instance.status,
      'waterConsumption': instance.waterConsumption,
      'tariff': instance.tariff,
      'paidAt': instance.paidAt?.toIso8601String(),
      'createdAt': instance.createdAt?.toIso8601String(),
    };

_$InvoiceListResponseImpl _$$InvoiceListResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$InvoiceListResponseImpl(
      data: (json['data'] as List<dynamic>)
          .map((e) => Invoice.fromJson(e as Map<String, dynamic>))
          .toList(),
      total: (json['total'] as num).toInt(),
      currentPage: (json['currentPage'] as num).toInt(),
      lastPage: (json['lastPage'] as num).toInt(),
    );

Map<String, dynamic> _$$InvoiceListResponseImplToJson(
        _$InvoiceListResponseImpl instance) =>
    <String, dynamic>{
      'data': instance.data,
      'total': instance.total,
      'currentPage': instance.currentPage,
      'lastPage': instance.lastPage,
    };
