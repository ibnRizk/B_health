import 'package:flutter/material.dart';
import 'package:health/core/custom_app_bar.dart';
import 'package:health/feature/others/presentation/views/widgets/other_view_body.dart';

import '../../../home/presentation/views/home_view.dart';

class OtherView extends StatelessWidget {
  const OtherView({super.key});
  static const String routeName = 'other';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: const Text('المزيد'),
        centerTitle: true,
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
      body: OtherViewBody(),
    );
  }
}
