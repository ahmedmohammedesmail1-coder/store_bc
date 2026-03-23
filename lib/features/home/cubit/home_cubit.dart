import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:store_bc/features/home/cubit/home_state.dart';
import 'package:store_bc/features/home/model/products_model.dart';
import 'package:store_bc/features/home/repo/home_repo.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(IntialHomeState());
  static HomeCubit get(BuildContext context) =>
      BlocProvider.of<HomeCubit>(context);
      ProductsModel? products;
  Future<void> getProducts() async {
    emit(LoadingHomeState());
    final result = await HomeRepo(dio: Dio()).getProduct();
    result.fold(
      ifLeft: (error) => emit(ErrorHomeState(error)),
      ifRight: (product) 
      {
        products = product;
        emit(SuccessHomeState(product));
        debugPrint('Products loaded successfully: ${product.product?.length} items');
      }
    );
  }
}
