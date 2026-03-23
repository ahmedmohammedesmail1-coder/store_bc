import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:store_bc/core/helper/assets_helper.dart';
import 'package:store_bc/features/home/repo/home_repo.dart';
import 'package:store_bc/features/home/screens/home_screen.dart';
import 'package:store_bc/features/login/cubit/login_cubit.dart';
import 'package:store_bc/features/login/cubit/login_states.dart';
import 'package:store_bc/features/login/widgets/custom_button.dart';
import 'package:store_bc/features/login/widgets/custom_text_field.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});
  final loginFormKey = GlobalKey<FormState>();
  final userNameController = TextEditingController();
  final passwordController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: BlocProvider(
        create: (context) => LoginCubit(dio: Dio()),
        child: Scaffold(
          body: SafeArea(
            child: Form(
              key: loginFormKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(48, 0, 48, 18),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        color: Colors.grey[200],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: Image.asset(AssetsHelper.loginImage),
                      ),
                    ),
                  ),
                  const Text(
                    'Welcome Back',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 16),
                  CustomTextField(
                    controller: userNameController,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your username';
                      }
                      return null;
                    },
                    hintText: 'username',
                    prefixIcon: Icon(Icons.email),
                  ),
                  CustomTextField(
                    controller: passwordController,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your password';
                      }
                      if (value.length < 6) {
                        return 'Password must be at least 6 characters';
                      }
                      return null;
                    },
                    hintText: 'password',
                    prefixIcon: Icon(Icons.lock),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 200),
                    child: Text(
                      'Forgot Your Password?',
                      style: TextStyle(color: Colors.blue),
                    ),
                  ),
                  SizedBox(height: 50),
                  BlocListener<LoginCubit, LoginStates>(
                    listener: (context, state) {
                      if (state is LoginSuccessState) {
                        debugPrint('Login successful');
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Center(
                              child: Text(
                                'Login successful',
                                style: TextStyle(color: Colors.green),
                              ),
                            ),
                          ),
                        );
                         Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => HomeScreen(),
                                ),
                              );
                      }
                      if (state is LoginErrorState) {
                        debugPrint('Login error: ${state.errorMessage}');
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Center(
                              child: Text(
                                'Login failed, please try again',
                                style: TextStyle(color: Colors.red),
                              ),
                            ),
                          ),
                        );
                      }
                    },
                    child: BlocBuilder<LoginCubit, LoginStates>(
                      buildWhen: (previous, current) {
                        return current is LoginLoadingState ||
                            current is LoginErrorState ||
                            current is LoginSuccessState;
                      },
                      builder: (context, state) {
                        LoginCubit loginCubit = BlocProvider.of<LoginCubit>(
                          context,
                        );
                        if (state is LoginLoadingState) {
                          return Center(child: CircularProgressIndicator());
                        }

                        return CustomButton(
                          onPressed: ()  {
                            if (loginFormKey.currentState!.validate()) {
                              loginCubit.login(
                                userName: userNameController.text,

                                password: passwordController.text,
                              );
                              debugPrint('Login button pressed');
                             
                             
                            }
                          },
                          text: 'Login',
                        );
                      },
                    ),
                  ),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Don\'t have an account?',
                        style: TextStyle(color: Colors.grey),
                      ),
                      TextButton(
                        onPressed: () {
                          debugPrint('Navigate to Sign Up screen');
                        },
                        child: Text(
                          'Sign Up',
                          style: TextStyle(color: Colors.blue),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
