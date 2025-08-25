import 'package:flutter/material.dart';
import 'package:health/core/custom_app_bar.dart';
import 'package:health/core/utils/app_assets.dart';
import 'package:health/feature/home/presentation/views/other_view.dart';
import 'package:health/feature/home/presentation/views/widgets/custom_ring_bottom.dart';

class ContactUsView extends StatelessWidget {
  const ContactUsView({super.key});
  static const String routeName = '/contact-us';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: const Text('اتصل بنا'),
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            Navigator.pushReplacementNamed(
              context,
              OtherView.routeName,
            );
          },
          icon: const Icon(
            Icons.arrow_back_ios_new_outlined,
            color: Colors.black,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            AspectRatio(
              aspectRatio: 1,
              child: Image.asset(
                AppAssets.helpCenter,
                width: double.infinity,
              ),
            ),
            CustomRingBottom(
              title: 'تواصل عبر واتساب    📞',
            ),
            SizedBox(height: 13),
            CustomRingBottom(title: 'الجوال   📞'),
          ],
        ),
      ),
    );
  }
}
