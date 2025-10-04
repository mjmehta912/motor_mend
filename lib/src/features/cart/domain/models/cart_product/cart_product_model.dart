import 'package:auto_parts/src/features/search/domain/models/product_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'cart_product_model.freezed.dart';
part 'cart_product_model.g.dart';

@freezed
class CartProduct with _$CartProduct {
  const factory CartProduct({
    @JsonKey(name: 'ICODE') required String id,
    @JsonKey(name: 'ItemName', defaultValue: '') required String name,
    @JsonKey(name: 'PartCode', defaultValue: '') required String partNumber,
    @JsonKey(name: 'ItemCompany', defaultValue: '') required String companyName,
    @JsonKey(name: 'QTY', defaultValue: 0) required int cartQnty,
  }) = _CartProduct;

  factory CartProduct.fromJson(Map<String, Object?> json) =>
      _$CartProductFromJson(json);

  factory CartProduct.fromProduct(Product product, {int cartQnty = 0}) {
    return CartProduct(
      id: product.id,
      name: product.name,
      partNumber: product.partNumber,
      companyName: product.companyName,
      cartQnty: cartQnty,
    );
  }
}
