import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class SplashViewBody extends StatelessWidget {
  const SplashViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            SvgPicture.asset('assets/images/app_icon.svg'),
            SvgPicture.asset(
              'assets/images/Vector (1).svg',
            ),
            SvgPicture.asset(
              'assets/images/Vector (1).svg',
            ),
          ],
        ),
      ),
    );
  }
}
