import 'package:flutter/material.dart';
import 'package:health/core/helper_functions/shadow.dart';
import 'package:health/core/utils/font_stayles.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.text,
    required this.color,
    required this.textColor,
    this.onTap,
  });
  final String text;
  final void Function()? onTap;
  final Color textColor;
  final Color color;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        height: 50,
        width: double.infinity,
        decoration: BoxDecoration(
          border: Border.all(color: Color(0xff1CAED7)),
          color: color,
          borderRadius: BorderRadius.circular(12),
          boxShadow: AppFunctions.generalBoxShadow2,
        ),
        child: Center(
          child: Text(
            text,
            style: FontStyles.font16bold.copyWith(
              color: textColor,
            ),
          ),
        ),
      ),
    );
  }
}
