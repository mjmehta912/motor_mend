// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ledger_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$LedgerImpl _$$LedgerImplFromJson(Map<String, dynamic> json) => _$LedgerImpl(
      id: (json['ID'] as num).toInt(),
      date: json['DATE'] as String? ?? '',
      number: json['INVNO'] as String? ?? '',
      remarks: json['REMARKS'] as String? ?? '',
      type: json['PNAMEC'] as String? ?? '',
      debit: json['Debit'] as num?,
      credit: json['Credit'] as num?,
      balance: json['BALANCE'] as String? ?? '',
    );

Map<String, dynamic> _$$LedgerImplToJson(_$LedgerImpl instance) =>
    <String, dynamic>{
      'ID': instance.id,
      'DATE': instance.date,
      'INVNO': instance.number,
      'REMARKS': instance.remarks,
      'PNAMEC': instance.type,
      'Debit': instance.debit,
      'Credit': instance.credit,
      'BALANCE': instance.balance,
    };
