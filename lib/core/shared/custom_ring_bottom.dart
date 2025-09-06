import 'package:flutter/material.dart';
import 'package:health/core/utils/app_colors.dart';

class CustomRingBottom extends StatelessWidget {
  const CustomRingBottom({
    super.key,
    this.title,
    this.onpressed,
  });
  final String? title;
  final void Function()? onpressed;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(vertical: 12),
        ),
        onPressed: onpressed,
        child: Text(
          title ?? "حجز موعد",
          style: TextStyle(
            fontSize: 16,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
