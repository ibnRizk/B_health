import 'package:flutter/material.dart';
import 'package:health/core/custom_phone_text_field.dart';
import 'package:health/core/utils/font_stayles.dart';
import 'package:health/feature/auth/presentation/views/widgets/custom_button.dart';
import 'package:health/feature/auth/presentation/views/widgets/custom_icon_button.dart';
import 'package:health/feature/auth/presentation/views/widgets/login_view_body_header.dart';
import 'package:health/core/custom_text_field.dart';

class SignUpViewBody extends StatelessWidget {
  const SignUpViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            LoginViewBodyHeader(title: 'تسجيل ملف طبي'),
            SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    'الهوية الوطنية/ الإقامة',
                    style: FontStyles.font14bold,
                  ),
                  SizedBox(height: 6),
                  CustomTextField(
                    hintText: 'الهوية الوطنية/ الإقامة',
                  ),

                  Text(
                    'الاسم بالكامل',
                    style: FontStyles.font14bold,
                  ),
                  SizedBox(height: 6),
                  CustomTextField(
                    hintText: 'الاسم بالكامل',
                  ),
                  Text(
                    'الهاتف',
                    style: FontStyles.font14bold,
                  ),
                  SizedBox(height: 6),
                  CustomphoneTextField(
                    method: LoginMethod.phone,
                    controller: TextEditingController(),
                  ),
                  Text(
                    'معلوماتك',
                    style: FontStyles.font14bold,
                  ),
                  SizedBox(height: 6),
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
                ],
              ),
            ),
            Row(children: [CustomIconButton()]),
          ],
        ),
      ),
    );
  }
}
