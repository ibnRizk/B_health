import 'package:flutter/material.dart';
import 'package:health/core/custom_app_bar.dart';
import 'package:health/feature/account/presentation/views/widgets/my_reservation_view_body.dart';

import '../../../home/presentation/views/home_view.dart';

class MyReservationView extends StatelessWidget {
  const MyReservationView({super.key});
  static const String routeName = '/my_reservation_view';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: const Text('حجوزاتي'),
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
      body: MyReservationViewBody(),
    );
  }
}
