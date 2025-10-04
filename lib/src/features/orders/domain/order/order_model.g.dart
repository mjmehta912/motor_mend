// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$OrderImpl _$$OrderImplFromJson(Map<String, dynamic> json) => _$OrderImpl(
      invNo: json['InvNo'] as String? ?? '',
      date: json['Date'] as String? ?? '',
      pCode: json['PCode'] as String? ?? '',
      pName: json['PNAME'] as String? ?? '',
      seCode: json['SECode'] as String? ?? '',
      seName: json['SENAME'] as String?,
      status: (json['Status'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$$OrderImplToJson(_$OrderImpl instance) =>
    <String, dynamic>{
      'InvNo': instance.invNo,
      'Date': instance.date,
      'PCode': instance.pCode,
      'PNAME': instance.pName,
      'SECode': instance.seCode,
      'SENAME': instance.seName,
      'Status': instance.status,
    };

_$OrderResponseImpl _$$OrderResponseImplFromJson(Map<String, dynamic> json) =>
    _$OrderResponseImpl(
      count: (json['count'] as num?)?.toInt() ?? 0,
      data: (json['data'] as List<dynamic>?)
              ?.map((e) => Order.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );

Map<String, dynamic> _$$OrderResponseImplToJson(_$OrderResponseImpl instance) =>
    <String, dynamic>{
      'count': instance.count,
      'data': instance.data,
    };
