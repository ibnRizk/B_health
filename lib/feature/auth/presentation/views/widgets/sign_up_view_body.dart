import 'package:flutter/material.dart';
import 'package:health/core/custom_phone_text_field.dart';
import 'package:health/feature/auth/presentation/views/widgets/custom_button.dart';
import 'package:health/feature/auth/presentation/views/widgets/custom_icon_button.dart';
import 'package:health/feature/auth/presentation/views/widgets/login_view_body_header.dart';
import 'package:health/core/custom_text_field.dart';

class SignUpViewBody extends StatelessWidget {
  const SignUpViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              LoginViewBodyHeader(title: 'تسجيل ملف طبي'),
              SizedBox(height: 10),
              Text(
                'الهوية الوطنية/ الإقامة',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),

              CustomTextField(
                hintText: 'الهوية الوطنية/ الإقامة',
              ),

              Text(
                'الاسم بالكامل',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),

              CustomTextField(hintText: 'الاسم بالكامل'),
              Text(
                'الهاتف',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),

              CustomphoneTextField(
                method: LoginMethod.phone,
                controller: TextEditingController(),
              ),
              Text(
                'معلوماتك',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Row(
                children: [
                  Text('انثي'),
                  SizedBox(width: 4),
                  Icon(
                    Icons.circle_outlined,
                    color: Color(0xff1CAED7),
                  ),
                  SizedBox(width: 4),
                  Text('ذكر'),
                  SizedBox(width: 4),
                  Icon(
                    Icons.circle_outlined,
                    color: Color(0xff1CAED7),
                  ),
                  SizedBox(width: 8),
                  Expanded(
                    child: CustomTextField(
                      hintText: 'السنة',
                    ),
                  ),
                  Expanded(
                    child: CustomTextField(
                      hintText: 'الشهر',
                    ),
                  ),
                  Expanded(
                    child: CustomTextField(
                      hintText: 'اليوم',
                    ),
                  ),
                ],
              ),
              CustomTextField(hintText: 'الجنسية'),
              CustomTextField(hintText: 'الوظيفة'),
              SizedBox(height: 10),
              CustomButton(
                text: 'تسجيل حساب',
                color: Color(0xff1CAED7),
                textColor: Colors.white,
              ),
              Row(children: [CustomIconButton()]),
            ],
          ),
        ),
      ),
    );
  }
}
