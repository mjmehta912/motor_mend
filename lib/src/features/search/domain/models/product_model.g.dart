// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ProductImpl _$$ProductImplFromJson(Map<String, dynamic> json) =>
    _$ProductImpl(
      id: json['ICODE'] as String,
      name: json['ItemName'] as String? ?? '',
      partNumber: json['PARTCODE'] as String? ?? '',
      companyName: json['ItemCompany'] as String? ?? '',
      cartQnty: (json['CartQty'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$$ProductImplToJson(_$ProductImpl instance) =>
    <String, dynamic>{
      'ICODE': instance.id,
      'ItemName': instance.name,
      'PARTCODE': instance.partNumber,
      'ItemCompany': instance.companyName,
      'CartQty': instance.cartQnty,
    };
