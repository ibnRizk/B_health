import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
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
            top: -20,
            right: -20,
            child: Image.asset(
              AppAssets.loginTopShape,
              width: 150.w,
            ),
          ),
        ],
      ),
    );
  }
}

 // Positioned(
      //   right: -80,
      //   top: -80,
      //   child: CircleAvatar(
      //     backgroundColor: Color.fromRGBO(
      //       46,
      //       202,
      //       245,
      //       1,
      //     ),
      //     radius: 150,
      //     child: Container(
      //       decoration: BoxDecoration(
      //         shape: BoxShape.circle,

      //         color: Color(0xff1CAED7),
      //       ),
      //       width: 250,
      //       height: 250,
      //       child: Center(
      //         child: Image.asset(
      //           AppAssets.loginTopShape,
      //         ),
      //       ),
      //     ),
      //   ),
      // ),