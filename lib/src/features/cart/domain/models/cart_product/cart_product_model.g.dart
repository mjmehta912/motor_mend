// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cart_product_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CartProductImpl _$$CartProductImplFromJson(Map<String, dynamic> json) =>
    _$CartProductImpl(
      id: json['ICODE'] as String,
      name: json['ItemName'] as String? ?? '',
      partNumber: json['PartCode'] as String? ?? '',
      companyName: json['ItemCompany'] as String? ?? '',
      cartQnty: (json['QTY'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$$CartProductImplToJson(_$CartProductImpl instance) =>
    <String, dynamic>{
      'ICODE': instance.id,
      'ItemName': instance.name,
      'PartCode': instance.partNumber,
      'ItemCompany': instance.companyName,
      'QTY': instance.cartQnty,
    };
