import 'package:flutter/material.dart';
import 'package:store_bc/core/routing/routes.dart';
void main(){

  runApp(const StoreBc());
}

class StoreBc extends StatelessWidget {
  const StoreBc({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: AppRouting.routes,
      initialRoute: AppRouting.onBoardingScreen,
    );
  }
}