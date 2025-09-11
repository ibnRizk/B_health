import 'package:flutter/material.dart';

import 'helper_functions/shadow.dart';
import 'utils/font_stayles.dart';

class CustomTextField extends StatelessWidget {
  final String hintText;
  final Widget? image;
  final TextAlign? textAlign;
  final FocusNode? focusNode;
  final bool autofocus;
  final VoidCallback? onTap;
  final TextEditingController? controller;
  final bool readOnly;
  final String? Function(String?)? validator;

  const CustomTextField({
    super.key,
    required this.hintText,
    this.image,
    this.textAlign,
    this.focusNode,
    this.autofocus = false,
    this.onTap,
    this.controller,
    this.readOnly = false,
    this.validator,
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
        child: TextFormField(
          controller: controller,
          focusNode: focusNode,
          autofocus: autofocus,
          readOnly: readOnly,
          onTap: onTap,
          validator: validator,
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
