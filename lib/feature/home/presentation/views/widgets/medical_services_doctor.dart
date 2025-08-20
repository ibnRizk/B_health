import 'package:flutter/material.dart';
import 'package:health/feature/home/presentation/views/widgets/doctor_card_item.dart';
import 'package:health/feature/home/presentation/views/widgets/medical_specialties.dart';

class MedicalServicesDoctor extends StatelessWidget {
  const MedicalServicesDoctor({super.key});
  static const String routeName = '/MedicalServicesDoctor';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        scrolledUnderElevation: 0,
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text('طب الاسنان'),
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            Navigator.pushReplacementNamed(
              context,
              MedicalSpecialties.routeName,
            );
          },
          icon: const Icon(
            Icons.arrow_back_ios_new_outlined,
            color: Colors.black,
          ),
        ),
      ),
      body: ListView.builder(
        itemBuilder: (context, index) => DoctorCardItem(),
        itemCount: 7,
      ),
    );
  }
}
