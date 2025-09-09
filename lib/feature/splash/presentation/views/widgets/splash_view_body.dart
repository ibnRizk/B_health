import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:health/constants.dart';
import 'package:health/core/services/shared_preferences_singleton.dart';
import 'package:health/core/utils/app_assets.dart';
import 'package:health/core/utils/app_colors.dart';
import 'package:health/feature/auth/presentation/views/login_view.dart';
import 'package:health/feature/onboarding/presentation/views/onboarding_view.dart';

import '../../../../home/presentation/views/home_view.dart';

class SplashViewBody extends StatefulWidget {
  const SplashViewBody({super.key});

  @override
  State<SplashViewBody> createState() =>
      _SplashViewBodyState();
}

class _SplashViewBodyState extends State<SplashViewBody> {
  @override
  void initState() {
    excuteNaviagtion();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      body: SafeArea(
        child: SizedBox(
          height: 1.sh,
          width: 1.sw,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Image.asset('$iconsPath/logo_ani2.gif'),
              Positioned(
                bottom: 40.0.h,
                child: Image.asset(
                  AppAssets.splashShape,
                  width: 1.sw,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void excuteNaviagtion() {
    bool isOnBoardingViewSeen =
        Prefs.getBool(kisOnBoardingViewSeen) ?? false;
    String? userName = Prefs.getString('userName');

    Future.delayed(const Duration(seconds: 4), () {
      if (mounted) {
        if (!isOnBoardingViewSeen) {
          // أول مرة → يروح Onboarding
          Navigator.pushReplacementNamed(
            context,
            OnboardingView.routeName,
          );
        } else {
          if (userName != null) {
            Navigator.pushReplacementNamed(
              context,
              HomeView.routeName,
            );
          } else {
            Navigator.pushReplacementNamed(
              context,
              LoginView.routeName,
            );
          }
        }
      }
    });
  }
}
