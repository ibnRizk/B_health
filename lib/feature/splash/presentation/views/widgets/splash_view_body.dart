import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:health/core/utils/app_assets.dart';
import 'package:health/core/utils/app_colors.dart';
import 'package:health/feature/onboarding/presentation/views/onboarding_view.dart';

class SplashViewBody extends StatefulWidget {
  const SplashViewBody({super.key});

  @override
  State<SplashViewBody> createState() =>
      _SplashViewBodyState();
}

class _SplashViewBodyState extends State<SplashViewBody> {
  @override
  void initState() {
    navigateToOnBoarding();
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

  navigateToOnBoarding() {
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) {
        Navigator.pushReplacementNamed(
          context,
          OnboardingView.routeName,
        );
      }
    });
  }
}
