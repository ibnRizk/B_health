import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:health/constants.dart';
import 'package:health/core/services/shared_preferences_singleton.dart';
import 'package:health/core/utils/app_assets.dart';
import 'package:health/core/utils/app_colors.dart';
import 'package:health/feature/auth/presentation/views/login_view.dart';
import 'package:health/feature/onboarding/presentation/views/widgets/sircle_peogress_indecator.dart';

class OnBoardingData extends StatelessWidget {
  const OnBoardingData({
    super.key,
    required this.image,
    required this.title,
    required this.subtitle,

    required this.currentIndex,
    required this.progress,
    required this.onTap,
  });
  final String image;
  final String title;
  final String subtitle;

  final int currentIndex;
  final double progress;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 50),
        Image.asset(image),
        SizedBox(height: 16),
        Expanded(
          child: Stack(
            children: [
              Positioned.fill(
                child: Image.asset(
                  AppAssets.onboardingShape,
                  fit: BoxFit.cover,
                  alignment: Alignment.center,
                ),
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Spacer(),
                  Text(
                    title,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white,
                    ),
                  ),
                  Spacer(),
                  Row(
                    mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                    children: [
                      TextButton(
                        onPressed: () {
                          Prefs.setBool(
                            kisOnBoardingViewSeen,
                            true,
                          );
                          Navigator.pushReplacementNamed(
                            context,
                            LoginView.routeName,
                          );
                        },
                        child: Text(
                          'تخطي',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Row(
                        mainAxisAlignment:
                            MainAxisAlignment.center,
                        children: List.generate(
                          3,
                          (index) => Padding(
                            padding: const EdgeInsets.all(
                              4.0,
                            ),
                            child: Container(
                              width: 15.w,
                              height: 5.h,
                              decoration: BoxDecoration(
                                shape: BoxShape.rectangle,
                                borderRadius:
                                    BorderRadius.circular(
                                      3.r,
                                    ),
                                color: currentIndex == index
                                    ? AppColors
                                          .secondaryColor
                                    : Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ),
                      CircularProgressIndicatorWithButton(
                        progress: progress,
                        onTap: onTap,
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
