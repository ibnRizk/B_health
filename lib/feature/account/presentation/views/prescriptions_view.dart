import 'package:flutter/material.dart';
import 'package:health/core/custom_app_bar.dart';
import 'package:health/feature/account/presentation/views/widgets/prescriptions_view_body.dart';

import '../../../home/presentation/views/home_view.dart';

class PrescriptionsView extends StatelessWidget {
  const PrescriptionsView({super.key});
  static const String routeName = '/prescriptions';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: const Text('روشتات'),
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
      body: PrescriptionsViewBody(),
    );
  }
}
