import 'package:dart_either/dart_either.dart';
import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';
import 'package:store_bc/features/home/model/products_model.dart';

class HomeRepo {
  final Dio dio;
  HomeRepo({required this.dio});
  Future<Either<String, ProductsModel>> getProduct() async {
    try {
      final result = await dio.get('https://dummyjson.com/products');
      if (result.statusCode == 200) {
        return Right(ProductsModel.fromJson(result.data));
      } else {
        return Left(
          'Failed to load products with status code: ${result.statusCode}',
        );
      }
    } catch (e) {
      debugPrint('Failed to load products: $e');
    }
    return Left('An error occurred while fetching products');
  }
}
