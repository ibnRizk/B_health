import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:health/core/helper_functions/shadow.dart';
import 'package:health/core/utils/app_colors.dart';

class BottomNaveItem extends StatelessWidget {
  const BottomNaveItem({
    super.key,
    this.activated,
    this.icon,
    this.onTap,
    this.title,
  });
  final String? icon;
  final String? title;
  final bool? activated;
  final void Function()? onTap;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 55.w,
      child: InkWell(
        onTap: onTap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (AppFunctions.isTablet(context))
              SizedBox(height: 4.h),
            AppFunctions.isTablet(context)
                ? Expanded(
                    child: Image.asset(
                      icon!,
                      width: 15.w,
                      color: activated!
                          ? AppColors.primaryColor
                          : Colors.black54,
                    ),
                  )
                : Image.asset(
                    icon!,
                    width: 22.w,
                    color: activated!
                        ? AppColors.primaryColor
                        : Colors.black54,
                  ),
            SizedBox(height: 2.h),
            AppFunctions.isTablet(context)
                ? Expanded(
                    child: Text(
                      title!,
                      style: TextStyle(
                        fontSize: 10.sp,
                        color: activated!
                            ? AppColors.primaryColor
                            : Colors.black54,
                      ),
                    ),
                  )
                : Text(
                    title!,
                    style: TextStyle(
                      fontSize: 10.sp,
                      color: activated!
                          ? AppColors.primaryColor
                          : Colors.black54,
                    ),
                  ),
          ],
        ),
      ),
    );
  }
}
