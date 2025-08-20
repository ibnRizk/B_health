import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:health/core/utils/app_assets.dart';

class CustomLogo extends StatelessWidget {
  const CustomLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.sizeOf(context).width * .5,
      height: MediaQuery.sizeOf(context).width * .5,

      child: Stack(
        children: [
          Positioned(
            right: -80,
            top: -80,
            child: CircleAvatar(
              backgroundColor: Color.fromRGBO(
                46,
                202,
                245,
                1,
              ),
              radius: 130,
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,

                  color: Color(0xff1CAED7),
                ),
                width: 250,
                height: 250,
                child: Center(
                  child: SvgPicture.asset(
                    AppAssets.onboarding1,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
