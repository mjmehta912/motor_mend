// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'invoice_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$InvoiceImpl _$$InvoiceImplFromJson(Map<String, dynamic> json) =>
    _$InvoiceImpl(
      id: json['INVNO'] as String,
      amount: json['AMOUNT'] as num,
      date: json['Date'] as String?,
      yearId: json['YearID'] as num,
      bookCode: json['BOOKCODE'] as String,
      dbc: json['DBC'] as String,
      status: json['STATUS'] as String?,
    );

Map<String, dynamic> _$$InvoiceImplToJson(_$InvoiceImpl instance) =>
    <String, dynamic>{
      'INVNO': instance.id,
      'AMOUNT': instance.amount,
      'Date': instance.date,
      'YearID': instance.yearId,
      'BOOKCODE': instance.bookCode,
      'DBC': instance.dbc,
      'STATUS': instance.status,
    };
