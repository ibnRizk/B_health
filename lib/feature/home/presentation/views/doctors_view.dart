import 'package:flutter/material.dart';
import 'package:health/core/custom_app_bar.dart';

import 'home_view.dart';
import 'widgets/doctors_view_body.dart';

class DoctorsView extends StatelessWidget {
  const DoctorsView({super.key});
  static const String routeName = 'doctors';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        backgroundColor: Colors.white,
        title: const Text('الاطباء'),
        centerTitle: true,
      ),
      body: DoctorsViewBody(),
    );
  }
}
