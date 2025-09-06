import 'package:flutter/material.dart';
import 'package:health/core/custom_app_bar.dart';
import 'package:health/feature/account/presentation/views/widgets/account_details_view_body.dart';

import '../../../home/presentation/views/home_view.dart';

class AccountDeatails extends StatelessWidget {
  const AccountDeatails({super.key});
  static const String routeName = '/account-deatails';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: const Text('تعديل الحساب الشخصي'),
        leading: IconButton(
          onPressed: () {
            Navigator.pushReplacementNamed(
              context,
              HomeView.routeName,
            );
          },
          icon: const Icon(
            Icons.arrow_back_ios_new_outlined,
            color: Colors.black,
          ),
        ),
      ),
      body: AccountDetailsViewBody(),
    );
  }
}
