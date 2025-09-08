import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:health/core/helper_functions/shadow.dart';
import 'package:health/core/utils/app_assets.dart';
import 'package:health/core/utils/app_colors.dart';
import 'package:health/core/utils/font_stayles.dart';
import 'package:health/feature/auth/presentation/cubit/auth_cubit_cubit.dart';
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
  final formKey = GlobalKey<FormState>();
  final TextEditingController phoneController =
      TextEditingController();
  final TextEditingController fileController =
      TextEditingController();
  final TextEditingController idController =
      TextEditingController();

  @override
  void dispose() {
    phoneController.dispose();
    fileController.dispose();
    idController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthCubitState>(
      listener: (context, state) {
        if (state is AuthCubitLoading) {
          showDialog(
            context: context,
            barrierDismissible: false,
            builder: (_) => const Center(
              child: CircularProgressIndicator(),
            ),
          );
        } else if (state is AuthCubitSuccess) {
          Navigator.of(context, rootNavigator: true).pop();

          Navigator.pushReplacementNamed(
            context,
            HomeView.routeName,
          );
        } else if (state is AuthCubitError) {
          Navigator.of(context, rootNavigator: true).pop();

          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message)),
          );
        }
      },
      builder: (context, state) {
        return Scaffold(
          body: Stack(
            children: [
              SingleChildScrollView(
                child: Column(
                  mainAxisAlignment:
                      MainAxisAlignment.start,
                  crossAxisAlignment:
                      CrossAxisAlignment.end,
                  children: [
                    LoginViewBodyHeader(
                      title: 'تسجيل الدخول',
                    ),
                    SizedBox(height: 86.h),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                      ),
                      child: Text(
                        'اختر طريقة التسجيل',
                        style: FontStyles.font14bold,
                      ),
                    ),
                    SizedBox(height: 16.h),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                      ),
                      child: Row(
                        mainAxisAlignment:
                            MainAxisAlignment.center,
                        children: [
                          buildMethodButton(
                            'الهوية الوطنية',
                            2,
                          ),
                          buildMethodButton('رقم الملف', 1),
                          buildMethodButton(
                            'رقم الهاتف',
                            0,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 39.h),

                    Align(
                      alignment: Alignment.centerRight,

                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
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

                    Form(
                      key: formKey,
                      child: CustomInputTextField(
                        method: selectedMethod == 0
                            ? LoginMethod.phone
                            : selectedMethod == 1
                            ? LoginMethod.fileNumber
                            : LoginMethod.nationalId,
                        controller: selectedMethod == 0
                            ? phoneController
                            : selectedMethod == 1
                            ? fileController
                            : idController,
                      ),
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
                              if (formKey.currentState!
                                  .validate()) {
                                final identityValue =
                                    selectedMethod == 0
                                    ? phoneController.text
                                          .trim()
                                    : selectedMethod == 1
                                    ? fileController.text
                                          .trim()
                                    : idController.text
                                          .trim();

                                context
                                    .read<AuthCubit>()
                                    .login(
                                      identityValue:
                                          identityValue,
                                      mobile:
                                          phoneController
                                              .text
                                              .trim(),
                                    );
                              }
                            },
                            text: 'تسجيل الدخول',
                            color: Color(0xff1CAED7),
                            textColor: Colors.white,
                          ),
                        ),
                        SizedBox(width: 12),
                      ],
                    ),
                    SizedBox(height: 24.h),

                    Row(
                      mainAxisAlignment:
                          MainAxisAlignment.center,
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
                    SizedBox(height: 68.h),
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
                    Row(
                      children: [
                        Image.asset(
                          AppAssets.loginBottomShape,
                          width: 113.w,
                          height: 100.h,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget buildMethodButton(String title, int index) {
    bool isSelected = selectedMethod == index;
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: GestureDetector(
          onTap: () {
            setState(() {
              selectedMethod = index;
            });
          },
          child: Container(
            width: 120.w,
            height: 50.h,
            decoration: BoxDecoration(
              boxShadow: AppFunctions.generalBoxShadow2,

              color: isSelected
                  ? AppColors.primaryColor
                  : Colors.white,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Center(
              child: Text(
                title,
                style: FontStyles.font16normal.copyWith(
                  color: isSelected
                      ? Colors.white
                      : Colors.black,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
