import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:health/core/utils/app_colors.dart';
import 'package:health/core/utils/font_stayles.dart';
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
                style: FontStyles.font14normal.copyWith(
                  color: AppColors.primaryColor,
                ),
              ),
            ),
            Text(
              'التخصصات الطبية',
              style: FontStyles.font16normal,
            ),
          ],
        ),
        SizedBox(height: 10.h),
        SizedBox(
          height: 112,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: 8,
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
