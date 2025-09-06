import 'package:flutter/material.dart';
import 'package:health/core/utils/app_assets.dart';
import 'package:health/feature/others/presentation/views/contact_us_view.dart';
import 'package:health/feature/others/presentation/views/insurance_data_view.dart';
import 'package:health/feature/others/presentation/views/widgets/about_community.dart';

import 'other_view_body_item.dart';

class OtherViewBody extends StatelessWidget {
  const OtherViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Image.asset('assets/icons/app_logo.png'),
          ),
          OtherViewBodyItem(
            ontap: () {
              Navigator.pushReplacementNamed(
                context,
                InsuranceDataView.routeName,
              );
            },
            title: 'بيانات التامين',
            image: AppAssets.safetyDataIcon,
          ),
          OtherViewBodyItem(
            ontap: () {
              Navigator.pushReplacementNamed(
                context,
                AboutCommunity.routeName,
              );
            },
            title: 'عن المجمع',
            image: AppAssets.contactUsIcon,
          ),
          OtherViewBodyItem(
            ontap: () {
              Navigator.pushReplacementNamed(
                context,
                ContactUsView.routeName,
              );
            },
            title: 'تواصل معنا',
            image: AppAssets.contactUsIcon,
          ),
          OtherViewBodyItem(
            ontap: () {},
            title: 'حذف الحساب',
            image: AppAssets.deleteAccountIcon,
          ),
          OtherViewBodyItem(
            ontap: () {},
            title: 'تسجيل خروج',
            image: AppAssets.logoutIcon,
          ),
        ],
      ),
    );
  }
}
