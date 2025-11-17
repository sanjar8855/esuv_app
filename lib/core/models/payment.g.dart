// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payment.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PaymentImpl _$$PaymentImplFromJson(Map<String, dynamic> json) =>
    _$PaymentImpl(
      id: (json['id'] as num).toInt(),
      customerId: (json['customerId'] as num).toInt(),
      customerName: json['customerName'] as String,
      amount: (json['amount'] as num).toInt(),
      paymentDate: DateTime.parse(json['paymentDate'] as String),
      paymentMethod: json['paymentMethod'] as String,
      status: json['status'] as String,
      confirmed: json['confirmed'] as bool,
      invoiceId: (json['invoiceId'] as num?)?.toInt(),
      receiptNumber: json['receiptNumber'] as String?,
      notes: json['notes'] as String?,
      confirmedBy: (json['confirmedBy'] as num?)?.toInt(),
      confirmedAt: json['confirmedAt'] == null
          ? null
          : DateTime.parse(json['confirmedAt'] as String),
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
    );

Map<String, dynamic> _$$PaymentImplToJson(_$PaymentImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'customerId': instance.customerId,
      'customerName': instance.customerName,
      'amount': instance.amount,
      'paymentDate': instance.paymentDate.toIso8601String(),
      'paymentMethod': instance.paymentMethod,
      'status': instance.status,
      'confirmed': instance.confirmed,
      'invoiceId': instance.invoiceId,
      'receiptNumber': instance.receiptNumber,
      'notes': instance.notes,
      'confirmedBy': instance.confirmedBy,
      'confirmedAt': instance.confirmedAt?.toIso8601String(),
      'createdAt': instance.createdAt?.toIso8601String(),
    };

_$PaymentListResponseImpl _$$PaymentListResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$PaymentListResponseImpl(
      data: (json['data'] as List<dynamic>)
          .map((e) => Payment.fromJson(e as Map<String, dynamic>))
          .toList(),
      total: (json['total'] as num).toInt(),
      currentPage: (json['currentPage'] as num).toInt(),
      lastPage: (json['lastPage'] as num).toInt(),
    );

Map<String, dynamic> _$$PaymentListResponseImplToJson(
        _$PaymentListResponseImpl instance) =>
    <String, dynamic>{
      'data': instance.data,
      'total': instance.total,
      'currentPage': instance.currentPage,
      'lastPage': instance.lastPage,
    };
