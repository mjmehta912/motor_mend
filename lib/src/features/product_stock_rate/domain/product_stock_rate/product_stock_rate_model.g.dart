// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_stock_rate_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ProductStockRateImpl _$$ProductStockRateImplFromJson(
        Map<String, dynamic> json) =>
    _$ProductStockRateImpl(
      partCode: json['PARTCODE'] as String? ?? '',
      name: json['ItemName'] as String? ?? '',
      companyName: json['ItemCompany'] as String? ?? '',
      rate: json['SalesRate'] as num? ?? 0,
      stock: json['Stock'] as num? ?? 0,
      unit: json['Unit'] as String? ?? '',
    );

Map<String, dynamic> _$$ProductStockRateImplToJson(
        _$ProductStockRateImpl instance) =>
    <String, dynamic>{
      'PARTCODE': instance.partCode,
      'ItemName': instance.name,
      'ItemCompany': instance.companyName,
      'SalesRate': instance.rate,
      'Stock': instance.stock,
      'Unit': instance.unit,
    };
