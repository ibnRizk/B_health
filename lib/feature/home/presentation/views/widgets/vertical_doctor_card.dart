import 'package:flutter/material.dart';
import 'package:health/core/utils/app_colors.dart';
import 'package:health/feature/doctors/presentation/views/doctor_book_veiw.dart';

import '../../../../../core/shared/custom_ring_bottom.dart';

class VerticalDoctorCard extends StatelessWidget {
  const VerticalDoctorCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(
        vertical: 4,
        horizontal: 4,
      ),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              'assets/icons/big_doctor.png',
            ),
          ),
          const Text(
            "محمد أحمد أبو الوفا",
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 2),

          const Text(
            'طبيب جراح عام',
            style: TextStyle(
              fontSize: 14,
              color: AppColors.primaryColor,
              fontWeight: FontWeight.bold,
            ),
          ),
          const Text(
            'استشاري جراحات الأطفال ',
            style: TextStyle(
              fontSize: 12,
              color: Colors.black,
            ),
          ),
          SizedBox(height: 10),
          CustomRingBottom(
            onpressed: () {
              Navigator.pushReplacementNamed(
                context,
                DoctorBookVeiw.routeName,
              );
            },
          ),
        ],
      ),
    );
  }
}
