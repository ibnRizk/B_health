import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CircularProgressIndicatorWithButton
    extends StatelessWidget {
  const CircularProgressIndicatorWithButton({
    super.key,
    required this.progress,
    required this.onTap,
  });
  final double progress;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Container(
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white,
          ),
          width: 40.w,
          height: 40.h,
          child: CircularProgressIndicator(
            value: progress,
            strokeWidth: 4,
            backgroundColor: Colors.grey[300],
            color: Color(0xff3C3D6B),
          ),
        ),
        IconButton(
          icon: Transform.rotate(
            angle: 3.14,
            child: const Icon(
              Icons.arrow_back_ios_new_rounded,
              color: Colors.blue,
            ),
          ),
          onPressed: onTap,
        ),
      ],
    );
  }
}
