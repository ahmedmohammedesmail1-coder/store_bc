import 'package:store_bc/features/home/model/product_model.dart';

class ProductsModel
{
List<ProductModel>? product;
ProductsModel({this.product});
factory ProductsModel.fromJson(Map<String, dynamic> json)
{
  return ProductsModel(
    product: (json['products'] as List<dynamic>? ??[])
        .map((item) => ProductModel.fromJson(item as Map<String, dynamic>))
        .toList(),
  );
}
}