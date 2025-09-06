import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:health/core/utils/app_assets.dart';
import 'package:health/core/utils/app_colors.dart';
import 'package:health/feature/doctors/presentation/views/doctors_view.dart';
import 'package:health/feature/medical_services/presentation/views/medical_services_view.dart';
import 'package:health/feature/account/presentation/views/my_account_view.dart';
import 'package:health/feature/others/presentation/views/other_view.dart';
import 'package:health/feature/home/presentation/views/widgets/home_view_body.dart';
import 'bottom_nave_item.dart';

class CustomBottomNavBar extends StatefulWidget {
  const CustomBottomNavBar({super.key});

  @override
  State<CustomBottomNavBar> createState() =>
      _CustomBottomNavBarState();
}

class _CustomBottomNavBarState
    extends State<CustomBottomNavBar> {
  int currentIndex = 2;

  final List<Widget> pages = const [
    DoctorsView(),
    MedicalServicesView(),
    HomeViewBody(),
    MyAccountView(),
    OtherView(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: pages[currentIndex],

      floatingActionButtonLocation:
          FloatingActionButtonLocation.centerDocked,
      floatingActionButton: Transform.translate(
        offset: Offset(0, 24.h),
        child: InkWell(
          onTap: () {
            setState(() => currentIndex = 2);
          },
          child: Container(
            width: 75.w,
            height: 75.w,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.primaryColor,
              border: Border.all(
                color: Colors.white,
                width: 4.r,
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  AppAssets.homeIcon,
                  height: 32.h,
                  width: 32.w,
                ),
                SizedBox(height: 2.h),
                Text(
                  "الرئيسية",
                  style: TextStyle(
                    fontSize: 10.sp,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),

      bottomNavigationBar: Transform.translate(
        offset: Offset(0, -14.h),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          height: 75.h,
          width: 1.sw,
          decoration: const BoxDecoration(
            color: Colors.white,
            image: DecorationImage(
              image: AssetImage(AppAssets.bottomNavBar),
              fit: BoxFit.fill,
            ),
          ),
          child: Row(
            mainAxisAlignment:
                MainAxisAlignment.spaceAround,
            children: [
              BottomNaveItem(
                icon: AppAssets.moreIcon,
                title: "المزيد",
                activated: currentIndex == 4,
                onTap: () =>
                    setState(() => currentIndex = 4),
              ),

              BottomNaveItem(
                icon: AppAssets.profileIcon,
                title: "حسابي",
                activated: currentIndex == 3,
                onTap: () =>
                    setState(() => currentIndex = 3),
              ),
              SizedBox(width: 100.w),
              BottomNaveItem(
                icon: AppAssets.services,
                title: "خدمات",
                activated: currentIndex == 1,
                onTap: () =>
                    setState(() => currentIndex = 1),
              ),
              BottomNaveItem(
                icon: AppAssets.doctorsIcon,
                title: "الأطباء",
                activated: currentIndex == 0,
                onTap: () =>
                    setState(() => currentIndex = 0),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
