import 'package:flutter/material.dart';
import 'package:health/core/utils/font_stayles.dart';

class CustomTextField extends StatelessWidget {
  final String hintText;
  final Widget? image;
  final TextAlign? textAlign;
  const CustomTextField({
    super.key,
    required this.hintText,
    this.image,
    this.textAlign,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Container(
        margin: EdgeInsets.symmetric(
          vertical: 5,
        ), // مسافة حوالين الـ TextField
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 6,
              offset: Offset(0, 3), // مكان الظل
            ),
          ],
        ),
        child: TextField(
          decoration: InputDecoration(
            prefixIcon: image,
            hintText: hintText,
            hintStyle: FontStyles.font14normal,
            alignLabelWithHint: true,
            hintTextDirection: TextDirection.rtl,
            border: InputBorder.none,
            contentPadding: EdgeInsets.symmetric(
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
