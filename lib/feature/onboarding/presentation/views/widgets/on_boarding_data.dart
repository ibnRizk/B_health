import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:health/feature/auth/presentation/views/login_view.dart';
import 'package:health/feature/onboarding/presentation/views/widgets/sircle_peogress_indecator.dart';

class OnBoardingData extends StatelessWidget {
  const OnBoardingData({
    super.key,
    required this.image,
    required this.title,
    required this.subtitle,
    required this.background,
    required this.currentIndex,
    required this.progress,
    required this.onTap,
  });
  final String image;
  final String title;
  final String subtitle;
  final String background;
  final int currentIndex;
  final double progress;
  final void Function()? onTap;
  static const List<Map<String, String>> boardingData = [
    {
      'image': 'assets/images/Group.svg',
      'background': 'assets/images/Subtract (1).svg',
      'title': 'احجز موعدك مع طبيبك وانت في مكانك',
      'subtitle':
          'احجز موعدك مع طبيبك وانت في مكانك بكل سهولة',
    },
    {
      'image': 'assets/images/Frame.svg',
      'background': 'assets/images/Subtract (1).svg',
      'title': 'راجع تقاريرك واشعاتك بكل سهولة',
      'subtitle':
          'حمل تقاريرك واشعاتك داخل التطبيق لنطلع عليها',
    },
    {
      'image': 'assets/images/Frame (1).svg',
      'background': 'assets/images/Subtract (1).svg',
      'title': 'خدمة طبية متميزة',
      'subtitle':
          'لدينا طاقم طبي متميز يقدم حلول طبية مدروسة',
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 50),
        SvgPicture.asset(image),
        SizedBox(height: 16),
        Expanded(
          child: Stack(
            children: [
              Positioned.fill(
                child: SvgPicture.asset(
                  background,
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
                          Navigator.pushReplacementNamed(
                            context,
                            LoginView.routeName,
                          );
                        },
                        child: Text(
                          'تخطي',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 20,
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
                              width: 10,
                              height: 10,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: currentIndex == index
                                    ? Colors.black
                                    : Colors.grey,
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
