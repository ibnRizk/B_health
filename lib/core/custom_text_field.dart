import 'package:flutter/material.dart';
import 'package:health/core/helper_functions/shadow.dart';
import 'package:health/core/utils/font_stayles.dart';

class CustomTextField extends StatelessWidget {
  final String hintText;
  final Widget? image;
  final TextAlign? textAlign;
  final FocusNode?
  focusNode; // إضافة FocusNode للتحكم بالكيبورد
  final bool autofocus; // إمكانية تفعيل autofocus

  const CustomTextField({
    super.key,
    required this.hintText,
    this.image,
    this.textAlign,
    this.focusNode,
    this.autofocus = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 5),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: AppFunctions.generalBoxShadow,
        ),
        child: TextField(
          focusNode: focusNode,
          autofocus: autofocus,
          decoration: InputDecoration(
            prefixIcon: image,
            hintText: hintText,
            hintStyle: FontStyles.font14normal,
            alignLabelWithHint: true,
            hintTextDirection: TextDirection.rtl,
            border: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 4,
            ),
          ),
          textAlign: textAlign ?? TextAlign.right,
        ),
      ),
    );
  }
}
