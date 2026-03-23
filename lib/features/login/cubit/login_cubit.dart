import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:store_bc/features/login/cache/cache_helper.dart';
import 'package:store_bc/features/login/cubit/login_states.dart';
// ignore: depend_on_referenced_packages
import 'package:shared_preferences/shared_preferences.dart';


class LoginCubit extends Cubit<LoginStates> {
  LoginCubit({required this.dio}) : super(LoginInitialState());

  final Dio dio;
  Future<void> login({
    required String userName,
    required String password,
  }) async {
    try {
      emit(LoginLoadingState());
      
      final res = await dio.post(
        'https://dummyjson.com/auth/login',
        data: {'username': userName, 'password': password},
        options: Options(headers: {'Content-Type': 'application/json'}),
      );
      if (res.statusCode == 200) {
         await CacheHelper.saveToken(token: res.data['accessToken']);
         final prefs = await SharedPreferences.getInstance();
  await prefs.setBool('isLoggedIn', true);
         
        emit(LoginSuccessState());
        debugPrint('Access Token: ${res.data['accessToken']}');
        debugPrint('Login successful: ${res.data}');
        debugPrint('Login successful: ${res.statusCode}');
      } else {
        
        final prefs = await SharedPreferences.getInstance();
  await prefs.setBool('isLoggedIn', false);
        emit(
          LoginErrorState('Login failed with status code: ${res.statusCode}'),
        );
        debugPrint('Login failed: ${res.data}');
      }
    } catch (e) {
      emit(LoginErrorState(e.toString()));
      debugPrint('Login error: $e');
    }
  }
  static Future<bool> checkLogin() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getBool('isLoggedIn') ?? false;
}
}
