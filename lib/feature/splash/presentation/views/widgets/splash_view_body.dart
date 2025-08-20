import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:health/core/utils/app_assets.dart';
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
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Spacer(),
            SvgPicture.asset(AppAssets.coloredLogo),
            Spacer(),
            Image.asset(AppAssets.splashShape),

            SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  navigateToOnBoarding() {
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pushReplacementNamed(
        context,
        OnboardingView.routeName,
      );
    });
  }
}
