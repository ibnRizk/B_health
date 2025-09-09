import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:health/core/custom_phone_text_field.dart';
import 'package:health/core/shared/custom_circle.dart';
import 'package:health/core/shared/custom_drop_down.dart';
import 'package:health/core/utils/app_assets.dart';
import 'package:health/core/utils/font_stayles.dart';
import 'package:health/feature/auth/presentation/views/widgets/custom_button.dart';
import 'package:health/feature/auth/presentation/views/widgets/login_view_body_header.dart';
import 'package:health/core/custom_text_field.dart';
import 'package:health/feature/home/presentation/views/home_view.dart';

class SignUpViewBody extends StatefulWidget {
  const SignUpViewBody({super.key});

  @override
  State<SignUpViewBody> createState() =>
      _SignUpViewBodyState();
}

class _SignUpViewBodyState extends State<SignUpViewBody> {
  String? selectedNationality;
  String? selectedJob;
  String? selectedContract;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Scrollable content
          SingleChildScrollView(
            padding: EdgeInsets.only(bottom: 120.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                LoginViewBodyHeader(title: 'تسجيل ملف طبي'),
                SizedBox(height: 31.h),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16.0,
                  ),
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.end,
                    children: [
                      Text(
                        'الهوية الوطنية/ الإقامة',
                        style: FontStyles.font14bold,
                      ),
                      SizedBox(height: 6.h),
                      CustomTextField(
                        hintText: 'الهوية الوطنية/ الإقامة',
                      ),
                      SizedBox(height: 10),
                      Text(
                        'الاسم بالكامل',
                        style: FontStyles.font14bold,
                      ),
                      SizedBox(height: 6.h),
                      CustomTextField(
                        hintText: 'الاسم بالكامل',
                      ),
                      SizedBox(height: 10),
                      Text(
                        'الهاتف',
                        style: FontStyles.font14bold,
                      ),
                      SizedBox(height: 6.h),
                      CustomInputTextField(
                        method: LoginMethod.phone,
                        controller: TextEditingController(),
                      ),
                      SizedBox(height: 10),
                      Text(
                        'معلوماتك',
                        style: FontStyles.font14bold,
                      ),
                      SizedBox(height: 6),
                      Row(
                        children: [
                          Text('انثي'),
                          SizedBox(width: 4),
                          CustomCircle(isSelected: false),
                          SizedBox(width: 4),
                          Text('ذكر'),
                          SizedBox(width: 4),
                          CustomCircle(isSelected: true),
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
                      SizedBox(height: 10),
                      Text(
                        'العنوان بالكامل',
                        style: FontStyles.font14bold,
                      ),
                      SizedBox(height: 6),
                      CustomTextField(
                        hintText: 'اكتب العنوان بالكامل',
                      ),
                      SizedBox(height: 10),
                      Text(
                        'الجنسية',
                        style: FontStyles.font14bold,
                      ),
                      SizedBox(height: 6),
                      CustomDropdownButton(
                        label: "الجنسية",
                        selectedValue: selectedNationality,
                        items: [
                          "مصر",
                          "السعودية",
                          "الإمارات",
                          "ليبيا",
                          "السودان",
                          "الكويت",
                          "المغرب",
                        ],
                        onChanged: (val) => setState(
                          () => selectedNationality = val,
                        ),
                      ),
                      SizedBox(height: 10),
                      Text(
                        'الوظيفة',
                        style: FontStyles.font14bold,
                      ),
                      SizedBox(height: 6),
                      CustomDropdownButton(
                        label: "الوظيفة",
                        selectedValue: selectedJob,
                        items: [
                          "طبيب",
                          "مهندس",
                          "معلم",
                          "ممرض",
                          "محاسب",
                          "فني",
                          "إداري",
                        ],
                        onChanged: (val) => setState(
                          () => selectedJob = val,
                        ),
                      ),
                      SizedBox(height: 10),
                      Text(
                        'التعاقد',
                        style: FontStyles.font14bold,
                      ),
                      SizedBox(height: 6),
                      CustomDropdownButton(
                        label: "التعاقد",
                        selectedValue: selectedContract,
                        items: [
                          "نقدي",
                          "آجل",
                          "عقد دائم",
                          "جزئي",
                          "تجريبي",
                          "سنوي",
                          "شهري",
                        ],
                        onChanged: (val) => setState(
                          () => selectedContract = val,
                        ),
                      ),
                      SizedBox(height: 10),
                      Text(
                        'الرقم السري',
                        style: FontStyles.font14bold,
                      ),
                      SizedBox(height: 6),
                      CustomTextField(
                        hintText: 'اكتب الرقم السري',
                      ),
                      SizedBox(height: 20),
                      CustomButton(
                        onTap: () {
                          Navigator.pushReplacementNamed(
                            context,
                            HomeView.routeName,
                          );
                        },
                        text: 'تسجيل حساب',
                        color: Color(0xff1CAED7),
                        textColor: Colors.white,
                      ),
                      SizedBox(height: 20),
                    ],
                  ),
                ),
              ],
            ),
          ),

          Align(
            alignment: Alignment.bottomLeft,
            child: Image.asset(
              AppAssets.loginBottomShape,
              width: 113.w,
              height: 100.h,
              fit: BoxFit.cover,
            ),
          ),
        ],
      ),
    );
  }
}
