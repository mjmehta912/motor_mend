// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'outstanding_filter_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$OutstandingFilterImpl _$$OutstandingFilterImplFromJson(
        Map<String, dynamic> json) =>
    _$OutstandingFilterImpl(
      invoiceNumber: json['invoiceNumber'] as String?,
      startDate: json['startDate'] == null
          ? null
          : DateTime.parse(json['startDate'] as String),
      endDate: json['endDate'] == null
          ? null
          : DateTime.parse(json['endDate'] as String),
    );

Map<String, dynamic> _$$OutstandingFilterImplToJson(
        _$OutstandingFilterImpl instance) =>
    <String, dynamic>{
      'invoiceNumber': instance.invoiceNumber,
      'startDate': instance.startDate?.toIso8601String(),
      'endDate': instance.endDate?.toIso8601String(),
    };
