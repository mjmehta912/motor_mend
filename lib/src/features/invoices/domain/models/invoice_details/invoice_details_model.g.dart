// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'invoice_details_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$InvoiceProductImpl _$$InvoiceProductImplFromJson(Map<String, dynamic> json) =>
    _$InvoiceProductImpl(
      name: json['itemName'] as String? ?? '',
      partCode: json['partCode'] as String? ?? '',
      qnty: json['qty'] as String? ?? '',
      unit: json['unit'] as String? ?? '',
      rate: json['rate'] as String? ?? '',
      amount: json['amount'] as String? ?? '',
    );

Map<String, dynamic> _$$InvoiceProductImplToJson(
        _$InvoiceProductImpl instance) =>
    <String, dynamic>{
      'itemName': instance.name,
      'partCode': instance.partCode,
      'qty': instance.qnty,
      'unit': instance.unit,
      'rate': instance.rate,
      'amount': instance.amount,
    };
