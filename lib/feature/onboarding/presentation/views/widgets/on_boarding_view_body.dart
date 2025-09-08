// import 'package:flutter/material.dart';
// import 'package:health/core/utils/app_assets.dart';
// import '../../../../auth/presentation/views/login_view.dart';
// import 'on_boarding_data.dart';

// class OnBoardingViewBody extends StatefulWidget {
//   const OnBoardingViewBody({super.key});

//   @override
//   State<OnBoardingViewBody> createState() =>
//       _OnBoardingViewBodyState();
// }

// class _OnBoardingViewBodyState
//     extends State<OnBoardingViewBody> {
//   int currentIndex = 0;

//   final List<Map<String, String>> boardingData = [
//     {
//       'image': AppAssets.onboarding1,
//       'title': 'احجز موعدك مع طبيبك وانت في مكانك',
//       'subtitle':
//           'احجز موعدك مع طبيبك وانت في مكانك بكل سهولة',
//     },
//     {
//       'image': AppAssets.onboarding2,
//       'title': 'راجع تقاريرك واشعاتك بكل سهولة',
//       'subtitle':
//           'حمل تقاريرك واشعاتك داخل التطبيق لنطلع عليها',
//     },
//     {
//       'image': AppAssets.onboarding3,
//       'title': 'خدمة طبية متميزة',
//       'subtitle':
//           'لدينا طاقم طبي متميز يقدم حلول طبية مدروسة',
//     },
//   ];

//   void _next() {
//     if (currentIndex < boardingData.length - 1) {
//       setState(() {
//         currentIndex++;
//       });
//     } else {
//       Navigator.pushReplacementNamed(
//         context,
//         LoginView.routeName,
//       );
//     }
//   }

//   void _back() {
//     if (currentIndex > 0) {
//       setState(() {
//         currentIndex--;
//       });
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: Colors.transparent,
//         leading: IconButton(
//           onPressed: _back,
//           icon: const Icon(
//             Icons.arrow_back_ios_new_outlined,
//             color: Colors.black,
//           ),
//         ),
//       ),
//       body: Column(
//         children: [
//           Expanded(
//             child: Center(
//               child: AnimatedSwitcher(
//                 duration: const Duration(milliseconds: 500),
//                 transitionBuilder: (child, animation) {
//                   return FadeTransition(
//                     opacity: animation,
//                     child: SlideTransition(
//                       position: Tween<Offset>(
//                         begin: const Offset(1, 0),
//                         end: Offset.zero,
//                       ).animate(animation),
//                       child: child,
//                     ),
//                   );
//                 },
//                 child: OnBoardingData(
//                   key: ValueKey<int>(currentIndex),
//                   image:
//                       boardingData[currentIndex]['image']!,
//                   title:
//                       boardingData[currentIndex]['title']!,
//                   subtitle:
//                       boardingData[currentIndex]['subtitle']!,
//                   currentIndex: currentIndex,
//                   progress:
//                       (currentIndex + 1) /
//                       boardingData.length,
//                   onTap: _next,
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:health/constants.dart';
import 'package:health/core/services/shared_preferences_singleton.dart';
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
  double progress = 0;
  final PageController pageController = PageController();
  List<Map<String, String>> boardingData = [
    {
      'image': AppAssets.onboarding1,

      'title': 'احجز موعدك مع طبيبك وانت في مكانك',
      'subtitle':
          'احجز موعدك مع طبيبك وانت في مكانك بكل سهولة',
      'progress': '0.33',
    },
    {
      'image': AppAssets.onboarding2,

      'title': 'راجع تقاريرك واشعاتك بكل سهولة',
      'subtitle':
          'حمل تقاريرك واشعاتك داخل التطبيق لنطلع عليها',
      'progress': '0.67',
    },
    {
      'image': AppAssets.onboarding3,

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
    pageController.addListener(() {
      setState(() {
        progress =
            (pageController.page ?? 0) /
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
              scrollBehavior: ScrollBehavior(),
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
                        Prefs.setBool(
                          kisOnBoardingViewSeen,
                          true,
                        );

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
