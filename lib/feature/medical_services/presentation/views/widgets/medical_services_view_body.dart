import 'package:flutter/material.dart';
import 'package:health/core/utils/app_assets.dart';

class MedicalServicesViewBody extends StatelessWidget {
  const MedicalServicesViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          Image.asset(AppAssets.banner),
          SizedBox(height: 16),
          Image.asset(AppAssets.banner2),
          SizedBox(height: 16),
          Image.asset(AppAssets.banner3),
        ],
      ),
    );
  }
}
