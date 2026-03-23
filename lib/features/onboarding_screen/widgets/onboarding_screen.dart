import 'package:flutter/material.dart';
import 'package:store_bc/core/routing/routes.dart';
import 'package:store_bc/features/login/cubit/login_cubit.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SafeArea(
            child: Align(
              alignment: Alignment.topRight,
              child: Padding(
                padding: const EdgeInsets.only(top: 16, right: 16),
                child: Container(
                  alignment: Alignment.center,
                  height: 40,
                  width: 80,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text('English'),
                ),
              ),
            ),
          ),
          Container(
            height: 400,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              image: DecorationImage(
                image: NetworkImage(
                  'https://img.freepik.com/free-vector/sales-instagram-stories-set_23-2148335694.jpg?semt=ais_hybrid&w=740&q=80',
                ),
                fit: BoxFit.contain,
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.only(left: 16),
            child: Text(
              'Welcome to Store App',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ),
          SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.only(left: 16),
            child: Text('Your one-stop solution for all your shopping needs.'),
          ),

          SizedBox(height: 32),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(left: 16, right: 16),
              child: Row(
                children: [
                  Container(
                    width: 25,
                    height: 6,
                    decoration: BoxDecoration(
                      color: Colors.blueGrey,
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  SizedBox(width: 8),
                  Container(
                    width: 6,
                    height: 6,
                    decoration: BoxDecoration(
                      color: Colors.grey,
                      shape: BoxShape.circle,
                    ),
                  ),
                  SizedBox(width: 8),
                  Container(
                    width: 6,
                    height: 6,
                    decoration: BoxDecoration(
                      color: Colors.grey,
                      shape: BoxShape.circle,
                    ),
                  ),
                  Spacer(),
                  IconButton(
                    style: IconButton.styleFrom(
                      padding: EdgeInsets.all(12),
                      iconSize: 25,
                      backgroundColor: Colors.blueGrey,
                      foregroundColor: Colors.white,
                      shape: CircleBorder(),
                    ),
                    onPressed: () async {
                      await LoginCubit.checkLogin()
                          ? Navigator.pushNamed(context, AppRouting.homeScreen)
                          : Navigator.pushNamed(
                              context,
                              AppRouting.loginScreen,
                            );
                    },
                    icon: Icon(Icons.arrow_forward),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 16),
        ],
      ),
    );
  }
}
