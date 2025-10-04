// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'invoices_filter_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$InvoicesFilterImpl _$$InvoicesFilterImplFromJson(Map<String, dynamic> json) =>
    _$InvoicesFilterImpl(
      invoiceNumber: json['invoiceNumber'] as String?,
      startDate: json['startDate'] == null
          ? null
          : DateTime.parse(json['startDate'] as String),
      endDate: json['endDate'] == null
          ? null
          : DateTime.parse(json['endDate'] as String),
      statuses: (json['statuses'] as List<dynamic>?)
          ?.map((e) => $enumDecode(_$InvoiceStatusEnumMap, e))
          .toList(),
    );

Map<String, dynamic> _$$InvoicesFilterImplToJson(
        _$InvoicesFilterImpl instance) =>
    <String, dynamic>{
      'invoiceNumber': instance.invoiceNumber,
      'startDate': instance.startDate?.toIso8601String(),
      'endDate': instance.endDate?.toIso8601String(),
      'statuses':
          instance.statuses?.map((e) => _$InvoiceStatusEnumMap[e]!).toList(),
    };

const _$InvoiceStatusEnumMap = {
  InvoiceStatus.paid: 'paid',
  InvoiceStatus.unpaid: 'unpaid',
  InvoiceStatus.partlyPaid: 'partlyPaid',
};
