import 'package:flutter/material.dart';
import 'package:health/core/custom_app_bar.dart';
import 'package:health/feature/account/presentation/views/widgets/medical_test_view_body.dart';

import '../../../home/presentation/views/home_view.dart';

class MedicalTestView extends StatelessWidget {
  const MedicalTestView({super.key});
  static const String routeName = '/MedicalTestView';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: const Text('فحوصات طبية'),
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
      body: MedicalTestViewBody(),
    );
  }
}
