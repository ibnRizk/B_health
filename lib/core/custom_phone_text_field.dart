import 'package:flutter/material.dart';
import 'package:health/core/helper_functions/shadow.dart';
import 'package:health/core/utils/app_assets.dart';

enum LoginMethod { phone, fileNumber, nationalId }

class CustomInputTextField extends StatelessWidget {
  final LoginMethod method;
  final TextEditingController controller;

  const CustomInputTextField({
    super.key,
    required this.method,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 2),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: AppFunctions.generalBoxShadow,
        ),
        child: TextFormField(
          textAlign: TextAlign.right,
          controller: controller,
          keyboardType: _getKeyboardType(),
          decoration: InputDecoration(
            hintText: _getHintText(),
            prefixIcon: _getPrefixWidget(),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return 'من فضلك أدخل ${_getHintText()}';
            }
            if (method == LoginMethod.phone &&
                value.length < 10) {
              return 'رقم الهاتف غير صحيح';
            }
            if (method == LoginMethod.nationalId) {
              if (value.length != 14) {
                return 'الهوية الوطنية يجب أن تكون 14 رقم';
              }
              if (!RegExp(r'^[0-9]{14}$').hasMatch(value)) {
                return 'الهوية الوطنية يجب أن تحتوي على أرقام فقط';
              }

              int century = int.parse(value[0]);
              int year = int.parse(value.substring(1, 3));
              int month = int.parse(value.substring(3, 5));
              int day = int.parse(value.substring(5, 7));

              year = (century == 2 ? 1900 : 2000) + year;

              try {
                DateTime dob = DateTime(year, month, day);
                if (dob.isAfter(DateTime.now())) {
                  return 'تاريخ ميلاد غير صالح';
                }
              } catch (e) {
                return 'تاريخ ميلاد غير صالح';
              }
            }
            return null;
          },
        ),
      ),
    );
  }

  String _getHintText() {
    switch (method) {
      case LoginMethod.phone:
        return "رقم الهاتف";
      case LoginMethod.fileNumber:
        return "رقم الملف";
      case LoginMethod.nationalId:
        return "الهوية الوطنية";
    }
  }

  TextInputType _getKeyboardType() {
    switch (method) {
      case LoginMethod.phone:
      case LoginMethod.fileNumber:
      case LoginMethod.nationalId:
        return TextInputType.number;
    }
  }

  Widget? _getPrefixWidget() {
    if (method == LoginMethod.phone) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              AppAssets.eg,
              width: 24,
              height: 16,
            ),
            const SizedBox(width: 4),
            const Text(
              "+20",
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(width: 6),
            Container(
              width: 1,
              height: 20,
              color: Colors.grey,
            ), // فاصل
          ],
        ),
      );
    }
    return null;
  }
}
