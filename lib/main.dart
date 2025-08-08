import 'package:flutter/material.dart';
import 'package:health/feature/splash/presentation/views/splash_view.dart';

void main() {
  runApp(const BHealth());
}

class BHealth extends StatelessWidget {
  const BHealth({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
      ),
      home: SplashView(),
    );
  }
}
