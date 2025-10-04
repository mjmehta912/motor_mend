// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ledger_filter_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$LedgerFilterImpl _$$LedgerFilterImplFromJson(Map<String, dynamic> json) =>
    _$LedgerFilterImpl(
      startDate: json['startDate'] == null
          ? null
          : DateTime.parse(json['startDate'] as String),
      endDate: json['endDate'] == null
          ? null
          : DateTime.parse(json['endDate'] as String),
    );

Map<String, dynamic> _$$LedgerFilterImplToJson(_$LedgerFilterImpl instance) =>
    <String, dynamic>{
      'startDate': instance.startDate?.toIso8601String(),
      'endDate': instance.endDate?.toIso8601String(),
    };
