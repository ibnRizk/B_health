import 'package:flutter/material.dart';
import 'package:health/core/custom_app_bar.dart';
import 'package:health/feature/home/presentation/views/home_view.dart';
import 'package:health/feature/home/presentation/views/widgets/my_account_view_body.dart';

class MyAccountView extends StatelessWidget {
  const MyAccountView({super.key});
  static const String routeName = 'my-account';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        backgroundColor: Colors.white,
        title: const Text('حسابي'),
        centerTitle: true,
      ),
      body: MyAccountViewBody(),
    );
  }
}
