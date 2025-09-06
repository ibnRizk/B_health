import 'package:flutter/material.dart';
import 'package:health/core/custom_app_bar.dart';
import 'package:health/feature/home/presentation/views/home_view.dart';
import 'package:health/feature/doctors/presentation/views/widgets/doctor_book_view_body.dart';

class DoctorBookVeiw extends StatelessWidget {
  const DoctorBookVeiw({super.key});
  static const String routeName = 'doctor_book_veiw';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: const Text('محمد احمد ابو الوفي'),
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
      body: DoctorBookViewBody(),
    );
  }
}
