import 'package:flutter/material.dart';
import 'package:health/feature/home/presentation/views/widgets/custom_nav_bar_screen.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});
  static const String routeName = 'home';
  @override
  Widget build(BuildContext context) {
    return Scaffold(body: CustomNavBarScreen());
  }
}
