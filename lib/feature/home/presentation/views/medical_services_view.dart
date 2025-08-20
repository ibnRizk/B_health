import 'package:flutter/material.dart';
import 'package:health/core/custom_app_bar.dart';
import 'package:health/feature/home/presentation/views/home_view.dart';

import 'widgets/medical_services_view_body.dart';

class MedicalServicesView extends StatelessWidget {
  const MedicalServicesView({super.key});
  static const String routeName = 'medicalServicesView';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: const Text('الخدمات الطبية'),
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            Navigator.pushReplacementNamed(
              context,
              HomeView.routeName,
            );
          },
          icon: const Icon(
            Icons.arrow_back_ios_new_outlined,
            color: Colors.black,
          ),
        ),
      ),
      body: MedicalServicesViewBody(),
    );
  }
}
