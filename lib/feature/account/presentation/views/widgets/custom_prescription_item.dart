import 'package:flutter/material.dart';
import 'package:health/core/utils/app_assets.dart';
import 'package:health/core/utils/app_colors.dart';

import '../../../../../core/shared/custom_ring_bottom.dart';

class CustomPrescriptionItem extends StatelessWidget {
  const CustomPrescriptionItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 178,
      height: 165,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 6,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.end,
                  children: [
                    Text(
                      '35664',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: AppColors.primaryColor,
                      ),
                    ),
                    Text('د/محمد احمد ابوالوفي'),
                  ],
                ),

                SizedBox(width: 8),
                Image.asset(
                  'assets/icons/doctor_service1.png',
                  width: 20,
                  height: 20,
                ),
              ],
            ),
            SizedBox(height: 6),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text('02:25 م'),
                SizedBox(width: 8),

                Image.asset(
                  AppAssets.timerIcon,
                  width: 20,
                  height: 20,
                ),
              ],
            ),
            SizedBox(height: 6),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text('25-02-2025 '),
                SizedBox(width: 8),

                Image.asset(
                  AppAssets.safetyDataIcon,
                  width: 20,
                  height: 20,
                ),
              ],
            ),
            SizedBox(height: 13),
            CustomRingBottom(title: 'عرض الروشته'),
          ],
        ),
      ),
    );
  }
}
