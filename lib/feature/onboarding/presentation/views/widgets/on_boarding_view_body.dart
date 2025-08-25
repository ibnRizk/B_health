import 'package:flutter/material.dart';
import 'package:health/core/utils/app_assets.dart';

import '../../../../auth/presentation/views/login_view.dart';
import 'on_boarding_data.dart';

class OnBoardingViewBody extends StatefulWidget {
  const OnBoardingViewBody({super.key});

  @override
  State<OnBoardingViewBody> createState() =>
      _OnBoardingViewBodyState();
}

class _OnBoardingViewBodyState
    extends State<OnBoardingViewBody> {
  PageController controller = PageController();
  double progress = 0;
  final PageController pageController = PageController();
  List<Map<String, String>> boardingData = [
    {
      'image': AppAssets.onboarding1,
      'background': AppAssets.onboardingShape,
      'title': 'احجز موعدك مع طبيبك وانت في مكانك',
      'subtitle':
          'احجز موعدك مع طبيبك وانت في مكانك بكل سهولة',
      'progress': '0.33',
    },
    {
      'image': AppAssets.onboarding2,
      'background': AppAssets.onboardingShape,
      'title': 'راجع تقاريرك واشعاتك بكل سهولة',
      'subtitle':
          'حمل تقاريرك واشعاتك داخل التطبيق لنطلع عليها',
      'progress': '0.67',
    },
    {
      'image': AppAssets.onboarding3,
      'background': AppAssets.onboardingShape,
      'title': 'خدمة طبية متميزة',
      'subtitle':
          'لدينا طاقم طبي متميز يقدم حلول طبية مدروسة',
      'progress': '1',
    },
  ];
  int currentIndex = 0;
  @override
  void initState() {
    super.initState();
    controller.addListener(() {
      setState(() {
        progress =
            (controller.page ?? 0) /
            (boardingData.length - 1);
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: IconButton(
          onPressed: () {},
          icon: Icon(
            Icons.arrow_back_ios_new_outlined,
            color: Colors.black,
          ),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: PageView.builder(
              itemCount: boardingData.length,
              controller: pageController,
              onPageChanged: (value) {
                setState(() {
                  currentIndex = value;
                });
              },
              itemBuilder: (context, index) =>
                  OnBoardingData(
                    image: boardingData[index]['image']!,
                    background:
                        boardingData[index]['background']!,
                    title: boardingData[index]['title']!,
                    subtitle:
                        boardingData[index]['subtitle']!,
                    currentIndex: currentIndex,
                    progress: double.parse(
                      boardingData[index]['progress']!,
                    ),
                    onTap: () {
                      if (currentIndex <
                          boardingData.length - 1) {
                        pageController.nextPage(
                          duration: const Duration(
                            milliseconds: 300,
                          ),
                          curve:
                              Curves.fastLinearToSlowEaseIn,
                        );
                      } else {
                        Navigator.pushReplacementNamed(
                          context,
                          LoginView.routeName,
                        );
                      }
                    },
                  ),
            ),
          ),
        ],
      ),
    );
  }
}
