import 'package:flutter/material.dart';
import 'package:health/core/utils/app_colors.dart';
import 'package:health/feature/home/presentation/views/widgets/medical_specialties.dart';
import 'package:health/feature/home/presentation/views/widgets/medicla_item.dart';

class MedicalServices extends StatelessWidget {
  const MedicalServices({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            InkWell(
              onTap: () {
                Navigator.pushReplacementNamed(
                  context,
                  MedicalSpecialties.routeName,
                );
              },
              child: Text(
                'عرض الكل',
                style: TextStyle(
                  fontSize: 14,
                  color: AppColors.primaryColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Text(
              'التخصصات الطبية',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        SizedBox(height: 10),
        SizedBox(
          height: 112,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: 6,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8,
                ),
                child: MediclaItem(),
              );
            },
          ),
        ),
      ],
    );
  }
}
