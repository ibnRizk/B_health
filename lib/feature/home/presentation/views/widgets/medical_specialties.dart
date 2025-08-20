import 'package:flutter/material.dart';
import 'package:health/feature/home/presentation/views/home_view.dart';

import 'medicla_item.dart';

class MedicalSpecialties extends StatelessWidget {
  const MedicalSpecialties({super.key});
  static const String routeName = 'MedicalSpecialties';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text('التخصصات الطبية'),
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

      body: GridView.builder(
        itemCount: 43,
        gridDelegate:
            SliverGridDelegateWithFixedCrossAxisCount(
              childAspectRatio: .78,
              crossAxisCount: 4,
              mainAxisSpacing: 7,
              crossAxisSpacing: 7,
            ),
        itemBuilder: (context, index) => MediclaItem(),
      ),
    );
  }
}
