import 'package:flutter/material.dart';
import 'package:health/core/utils/app_assets.dart';
import 'package:health/core/utils/app_colors.dart';

import 'custom_ring_bottom.dart';

class CustomReservationItem extends StatelessWidget {
  const CustomReservationItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 187,
      height: 174,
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
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Row(
              children: [
                Image.asset(
                  AppAssets.customReservationCalender,
                  width: 24,
                  height: 24,
                ),
                Spacer(),
                Text(
                  'فهد محمد',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(width: 8),
                Image.asset(
                  AppAssets.avatar,
                  width: 50,
                  height: 50,
                ),
              ],
            ),
            SizedBox(height: 11),
            Text(
              'د/محمد احمد ابوالوفي',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 4),
            Text(
              'طبيب جراح عام',
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  '02:25 م',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(width: 8),

                Image.asset(
                  AppAssets.timerIcon,
                  width: 24,
                  height: 24,
                ),
              ],
            ),
            SizedBox(height: 7),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  '25-02-2025 ',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(width: 8),

                Image.asset(
                  AppAssets.safetyDataIcon,
                  width: 24,
                  height: 24,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
