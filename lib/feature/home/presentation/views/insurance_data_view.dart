import 'package:flutter/material.dart';
import 'package:health/core/custom_app_bar.dart';
import 'package:health/core/custom_text_field.dart';
import 'package:health/core/utils/app_assets.dart';
import 'package:health/feature/home/presentation/views/home_view.dart';
import 'package:health/feature/home/presentation/views/other_view.dart';
import 'package:health/feature/home/presentation/views/widgets/custom_ring_bottom.dart';

class InsuranceDataView extends StatelessWidget {
  const InsuranceDataView({super.key});
  static const String routeName = 'InsuranceDataView';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        backgroundColor: Colors.white,
        title: const Text('بيانات التأمين'),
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
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              'اسم التامين',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 6),
            CustomTextField(hintText: 'ادخل اسم التامين'),
            SizedBox(height: 12),
            Text(
              'فئة التامين ',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 6),
            CustomTextField(hintText: 'ادخل اسم الفئة'),
            SizedBox(height: 12),
            Text(
              ' تحميل بطاقة علاجية ',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 1,
                    offset: Offset(0, 3),
                  ),
                ],
              ),
              child: Center(
                child: Image.asset(
                  AppAssets.uploadIcon,
                  width: 50,
                  height: 50,
                ),
              ),
            ),
            Spacer(),
            CustomRingBottom(title: 'حفظ'),
            SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
