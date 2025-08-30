import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:health/core/helper_functions/shadow.dart';
import 'package:health/core/utils/app_colors.dart';
import 'package:health/core/utils/font_stayles.dart';
import 'package:health/feature/home/presentation/views/widgets/doctor_card_item.dart';

class DoctorsViewBody extends StatefulWidget {
  const DoctorsViewBody({super.key});

  @override
  State<DoctorsViewBody> createState() =>
      _DoctorsViewBodyState();
}

class _DoctorsViewBodyState extends State<DoctorsViewBody> {
  int selectedMethod = 0;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: SizedBox(
              height: 50,
              child: ListView(
                reverse: true,
                scrollDirection: Axis.horizontal,
                children: [
                  buildMethodButton('الكل', 0),
                  buildMethodButton('طب الاطفال', 1),
                  buildMethodButton('طب الاسنان', 2),
                  buildMethodButton('جراحة القلب', 3),
                  buildMethodButton('طب العيون', 4),
                ],
              ),
            ),
          ),
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) => DoctorCardItem(),
              childCount: 7,
            ),
          ),
        ],
      ),
    );
  }

  Widget buildMethodButton(String title, int index) {
    bool isSelected = selectedMethod == index;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: GestureDetector(
        onTap: () {
          setState(() {
            selectedMethod = index;
          });
        },
        child: Container(
          width: 120.w,
          height: 50.h,
          decoration: BoxDecoration(
            boxShadow: AppFunctions.generalBoxShadow2,

            color: isSelected
                ? AppColors.primaryColor
                : Colors.white,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Center(
            child: Text(
              title,
              style: FontStyles.font16normal.copyWith(
                color: isSelected
                    ? Colors.white
                    : Colors.black,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
