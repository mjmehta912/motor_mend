// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'outstanding_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$OutstandingImpl _$$OutstandingImplFromJson(Map<String, dynamic> json) =>
    _$OutstandingImpl(
      date: json['Date'] as String? ?? '',
      invoiceNumber: json['INVNO'] as String? ?? '',
      total: json['AMOUNT'] as num? ?? 0,
      outstanding: json['OUTSTANDING'] as num? ?? 0,
    );

Map<String, dynamic> _$$OutstandingImplToJson(_$OutstandingImpl instance) =>
    <String, dynamic>{
      'Date': instance.date,
      'INVNO': instance.invoiceNumber,
      'AMOUNT': instance.total,
      'OUTSTANDING': instance.outstanding,
    };
