import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:health/core/custom_phone_text_field.dart';
import 'package:health/core/utils/app_assets.dart';
import 'package:health/core/utils/font_stayles.dart';
import 'package:health/feature/auth/presentation/views/widgets/custom_button.dart';
import 'package:health/feature/auth/presentation/views/widgets/login_view_body_header.dart';
import 'package:health/core/custom_text_field.dart';
import 'package:health/feature/home/presentation/views/home_view.dart';

class SignUpViewBody extends StatelessWidget {
  const SignUpViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SingleChildScrollView(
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

                      Text(
                        'الاسم بالكامل',
                        style: FontStyles.font14bold,
                      ),
                      SizedBox(height: 6.h),
                      CustomTextField(
                        hintText: 'الاسم بالكامل',
                      ),

                      Text(
                        'الهاتف',
                        style: FontStyles.font14bold,
                      ),
                      SizedBox(height: 6.h),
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
                    ],
                  ),
                ),
              ],
            ),
          ),

          Row(
            children: [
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
        ],
      ),
    );
  }
}

// class SignUpViewBody extends StatelessWidget {
//   const SignUpViewBody({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SingleChildScrollView(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.end,
//           children: [
//             LoginViewBodyHeader(title: 'تسجيل ملف طبي'),
//             SizedBox(height: 31.h),
//             Padding(
//               padding: const EdgeInsets.symmetric(
//                 horizontal: 16.0,
//               ),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.end,
//                 children: [
//                   Text(
//                     'الهوية الوطنية/ الإقامة',
//                     style: FontStyles.font14bold,
//                   ),
//                   SizedBox(height: 6.h),
//                   CustomTextField(
//                     hintText: 'الهوية الوطنية/ الإقامة',
//                   ),

//                   Text(
//                     'الاسم بالكامل',
//                     style: FontStyles.font14bold,
//                   ),
//                   SizedBox(height: 6.h),
//                   CustomTextField(
//                     hintText: 'الاسم بالكامل',
//                   ),
//                   Text(
//                     'الهاتف',
//                     style: FontStyles.font14bold,
//                   ),
//                   SizedBox(height: 6.h),
//                   CustomphoneTextField(
//                     method: LoginMethod.phone,
//                     controller: TextEditingController(),
//                   ),
//                   Text(
//                     'معلوماتك',
//                     style: FontStyles.font14bold,
//                   ),
//                   SizedBox(height: 6),
//                   Row(
//                     children: [
//                       Text('انثي'),
//                       SizedBox(width: 4),
//                       Icon(
//                         Icons.circle_outlined,
//                         color: Color(0xff1CAED7),
//                       ),
//                       SizedBox(width: 4),
//                       Text('ذكر'),
//                       SizedBox(width: 4),
//                       Icon(
//                         Icons.circle_outlined,
//                         color: Color(0xff1CAED7),
//                       ),
//                       SizedBox(width: 8),
//                       Expanded(
//                         child: CustomTextField(
//                           hintText: 'السنة',
//                         ),
//                       ),
//                       Expanded(
//                         child: CustomTextField(
//                           hintText: 'الشهر',
//                         ),
//                       ),
//                       Expanded(
//                         child: CustomTextField(
//                           hintText: 'اليوم',
//                         ),
//                       ),
//                     ],
//                   ),
//                   CustomTextField(hintText: 'الجنسية'),
//                   CustomTextField(hintText: 'الوظيفة'),
//                   SizedBox(height: 10),
//                   CustomButton(
//                     onTap: () {
//                       Navigator.pushReplacementNamed(
//                         context,
//                         HomeView.routeName,
//                       );
//                     },
//                     text: 'تسجيل حساب',
//                     color: Color(0xff1CAED7),
//                     textColor: Colors.white,
//                   ),
//                 ],
//               ),
//             ),
//             Row(
//               children: [
//                 Stack(
//                   children: [
//                     Positioned(
//                       bottom: -20,
//                       child: Image.asset(
//                         AppAssets.loginBottomShape,
//                         width: 100.w,
//                         height: 100.h,
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
