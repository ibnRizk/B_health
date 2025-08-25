import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:health/core/utils/app_assets.dart';

class CustomIconButton extends StatelessWidget {
  const CustomIconButton({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 178.w,
      height: 178.h,
      child: Stack(
        children: [
          Positioned(
            bottom: 0.0,
            left: 0.0,
            child: Image.asset(
              AppAssets.loginBottomShape,
              width: 100.w,
            ),
          ),
        ],
      ),
    );
  }
}
