import 'package:app_smartedu_3220/common/entities/product/product_entity.dart';
import 'package:app_smartedu_3220/common/entities/product/variation_entity.dart';

class CartItem {
  final ProductEntity product;
  final VariationEntity selectedVariation;
  final String typeAttributeName;
  final String choiceAttributeName;

  CartItem({
    required this.product,
    required this.selectedVariation,
    required this.typeAttributeName,
    required this.choiceAttributeName,
  });
}
