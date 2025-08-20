import 'package:flutter/material.dart';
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
    return CustomScrollView(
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
    );
  }

  Widget buildMethodButton(String title, int index) {
    bool isSelected = selectedMethod == index;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
          backgroundColor: isSelected
              ? Colors.blue
              : Colors.grey[300],
          foregroundColor: isSelected
              ? Colors.white
              : Colors.black,
        ),
        onPressed: () {
          setState(() {
            selectedMethod = index;
          });
        },
        child: Text(title),
      ),
    );
  }
}
