import 'package:store_bc/features/home/model/products_model.dart';

abstract class HomeState {}

class IntialHomeState extends HomeState {}

class LoadingHomeState extends HomeState {}

class SuccessHomeState extends HomeState {
  ProductsModel product;
  SuccessHomeState(this.product);
}

class ErrorHomeState extends HomeState {
  final String errorMessage;
  ErrorHomeState(this.errorMessage);
}
