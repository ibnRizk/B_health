import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:health/core/utils/app_assets.dart';

class CustomIconButton extends StatelessWidget {
  const CustomIconButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 173,
      width: 173,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
      ),
      child: SvgPicture.asset(AppAssets.loginBottomShape),
    );
  }
}
