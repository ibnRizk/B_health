import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:health/core/utils/app_assets.dart';
import 'package:health/core/utils/font_stayles.dart';
import 'package:health/feature/home/presentation/views/alerm_view.dart';
import 'package:health/feature/home/presentation/views/search_view.dart';

class HomeViewBodyHeader extends StatelessWidget {
  const HomeViewBodyHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50.h,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          IconButton(
            onPressed: () {
              Navigator.pushReplacementNamed(
                context,
                AlermView.routeName,
              );
            },
            icon: Image.asset(AppAssets.notificationIcon),
          ),
          IconButton(
            onPressed: () {
              Navigator.pushReplacementNamed(
                context,
                SearchView.routeName,
              );
            },
            icon: Image.asset(
              AppAssets.searchIcon,
              width: 25.w,
              height: 35.h,
            ),
          ),
          Spacer(),
          Expanded(
            child: Column(
              children: [
                Text(
                  'اهلا بك',
                  style: FontStyles.font14normal,
                ),
                Text(
                  'فهد محمد',
                  style: FontStyles.font14normal,
                ),
              ],
            ),
          ),
          Container(
            margin: EdgeInsets.zero,
            width: 50.w,
            height: 50.h,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white,
            ),
            child: Center(
              child: Image.asset(
                AppAssets.avatar,

                height: 40.h,
                width: 40.w,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
