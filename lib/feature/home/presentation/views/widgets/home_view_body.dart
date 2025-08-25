import 'package:flutter/material.dart';
import 'package:health/feature/home/presentation/views/widgets/banner_slider.dart';
import 'package:health/feature/home/presentation/views/widgets/medical_services.dart';
import 'package:health/feature/home/presentation/views/widgets/vertical_doctor_card.dart';

import 'home_view_body_header.dart';

class HomeViewBody extends StatelessWidget {
  const HomeViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 16,
          ),
          child: ListView(
            children: [
              HomeViewBodyHeader(),
              SizedBox(height: 25),
              BannerSlider(),
              SizedBox(height: 20),
              MedicalServices(),
              SizedBox(height: 20),
              Align(
                alignment: Alignment.centerRight,
                child: Text(
                  'اطبائنا',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              GridView.builder(
                itemCount: 4,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                gridDelegate:
                    SliverGridDelegateWithFixedCrossAxisCount(
                      childAspectRatio: .58,
                      crossAxisCount: 2,
                      mainAxisSpacing: 7,
                      crossAxisSpacing: 7,
                    ),
                itemBuilder: (context, index) =>
                    VerticalDoctorCard(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
