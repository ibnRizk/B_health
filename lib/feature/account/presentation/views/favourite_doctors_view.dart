import 'package:flutter/material.dart';
import 'package:health/core/custom_app_bar.dart';
import 'package:health/feature/home/presentation/views/home_view.dart';
import 'package:health/feature/account/presentation/views/widgets/favourite_doctors_view_body.dart';

class FavouriteDoctorsView extends StatelessWidget {
  const FavouriteDoctorsView({super.key});
  static const String routeName = '/favourite-doctors';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: const Text('الاطباء المفضلة'),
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
      body: FavouriteDoctorsViewBody(),
    );
  }
}
