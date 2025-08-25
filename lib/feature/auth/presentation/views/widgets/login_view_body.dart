import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:health/core/utils/font_stayles.dart';
import 'package:health/feature/auth/presentation/views/sign_up_view.dart';
import 'package:health/feature/auth/presentation/views/widgets/custom_button.dart';
import 'package:health/feature/home/presentation/views/home_view.dart';

import '../../../../../core/custom_phone_text_field.dart';
import 'login_view_body_header.dart';

class LoginViewBody extends StatefulWidget {
  const LoginViewBody({super.key});

  @override
  State<LoginViewBody> createState() =>
      _LoginViewBodyState();
}

class _LoginViewBodyState extends State<LoginViewBody> {
  int selectedMethod = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                LoginViewBodyHeader(title: 'تسجيل الدخول'),
                SizedBox(height: 50),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                  ),
                  child: Text(
                    'اختر طريقة التسجيل',
                    style: FontStyles.font14bold,
                  ),
                ),
                Row(
                  mainAxisAlignment:
                      MainAxisAlignment.center,
                  children: [
                    buildMethodButton('رقم الهاتف', 0),
                    buildMethodButton('رقم الملف', 1),
                    buildMethodButton('الهوية الوطنية', 2),
                  ],
                ),
                SizedBox(height: 39.h),

                Align(
                  alignment: Alignment.centerRight,

                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                    ),
                    child: Text(
                      selectedMethod == 0
                          ? 'رقم الهاتف'
                          : selectedMethod == 1
                          ? 'رقم الملف'
                          : 'الهوية الوطنية',
                      style: FontStyles.font14bold,
                    ),
                  ),
                ),
                SizedBox(height: 9.h),

                CustomphoneTextField(
                  method: selectedMethod == 0
                      ? LoginMethod.phone
                      : selectedMethod == 1
                      ? LoginMethod.fileNumber
                      : LoginMethod.nationalId,
                  controller: TextEditingController(),
                ),
                SizedBox(height: 60.h),
                Row(
                  children: [
                    SizedBox(width: 12),
                    Expanded(
                      child: CustomButton(
                        onTap: () {
                          Navigator.pushReplacementNamed(
                            context,
                            HomeView.routeName,
                          );
                        },
                        text: 'دخول كزائر',
                        color: Colors.white,
                        textColor: Color(0xff1CAED7),
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: CustomButton(
                        onTap: () {
                          Navigator.pushReplacementNamed(
                            context,
                            HomeView.routeName,
                          );
                        },
                        text: 'تسجيل الدخول',
                        color: Color(0xff1CAED7),
                        textColor: Colors.white,
                      ),
                    ),
                    SizedBox(width: 12),
                  ],
                ),
                SizedBox(height: 18.h),

                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    InkWell(
                      onTap: () {
                        Navigator.pushReplacementNamed(
                          context,
                          SignUpView.routeName,
                        );
                      },
                      child: Text(
                        'افتح ملف طبي',
                        style: FontStyles.font16normal
                            .copyWith(
                              color: Color(0xff1CAED7),
                            ),
                      ),
                    ),
                    Text(
                      ' ليس لديك حساب؟ -',
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(width: 16),
                  ],
                ),
                SizedBox(height: 72.h),
                Column(
                  children: [
                    Text(
                      'يرجي الاتصال بنا إذا واجهتك أي مشكلة',
                      style: FontStyles.font14normal,
                    ),
                    SizedBox(height: 8),
                    Row(
                      mainAxisAlignment:
                          MainAxisAlignment.center,
                      children: [
                        Text(
                          '9549854954',
                          style: TextStyle(
                            color: Color(0xff1CAED7),
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Icon(
                          Icons.phone,
                          color: Color(0xff1CAED7),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildMethodButton(String title, int index) {
    bool isSelected = selectedMethod == index;
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            backgroundColor: isSelected
                ? Colors.blue
                : Colors.grey[300],
            foregroundColor: isSelected
                ? Colors.white
                : Colors.black,
          ),
          onPressed: () {
            setState(() {
              selectedMethod = index;
            });
          },
          child: Text(
            title,
            style: FontStyles.font16normal,
          ),
        ),
      ),
    );
  }
}
