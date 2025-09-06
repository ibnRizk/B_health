import 'package:flutter/material.dart';

class FavouriteDoctorsViewBody extends StatelessWidget {
  const FavouriteDoctorsViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,

      children: [
        Center(
          child: Image.asset(
            'assets/icons/no_doctors.png',
            width: 200,
            height: 200,
          ),
        ),
        Text(
          'لا يوجد اطباء مفضلة',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
      ],
    );
  }
}
