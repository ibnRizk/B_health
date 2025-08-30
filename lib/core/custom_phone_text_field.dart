import 'package:flutter/material.dart';
import 'package:health/core/helper_functions/shadow.dart';
import 'package:health/core/utils/app_assets.dart';

enum LoginMethod { phone, fileNumber, nationalId }

class CustomphoneTextField extends StatelessWidget {
  final LoginMethod method;
  final TextEditingController controller;

  const CustomphoneTextField({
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
        child: TextField(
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

// مثال على الاستخدام
class MyForm extends StatefulWidget {
  const MyForm({super.key});

  @override
  State<MyForm> createState() => _MyFormState();
}

class _MyFormState extends State<MyForm> {
  LoginMethod currentMethod = LoginMethod.phone;
  final controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextButton(
              onPressed: () => setState(
                () => currentMethod = LoginMethod.phone,
              ),
              child: const Text("تسجيل برقم الهاتف"),
            ),
            TextButton(
              onPressed: () => setState(
                () =>
                    currentMethod = LoginMethod.fileNumber,
              ),
              child: const Text("تسجيل برقم الملف"),
            ),
            TextButton(
              onPressed: () => setState(
                () =>
                    currentMethod = LoginMethod.nationalId,
              ),
              child: const Text("تسجيل بالهوية"),
            ),
          ],
        ),

        const SizedBox(height: 20),

        // الـ Custom Text Field
        CustomphoneTextField(
          method: currentMethod,
          controller: controller,
        ),
      ],
    );
  }
}
