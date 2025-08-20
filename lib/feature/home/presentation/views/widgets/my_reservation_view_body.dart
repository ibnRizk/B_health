import 'package:flutter/material.dart';
import 'package:health/feature/home/presentation/views/widgets/custom_reservation_item.dart';

import 'custom_medical_test_item.dart';

class MyReservationViewBody extends StatefulWidget {
  const MyReservationViewBody({super.key});

  @override
  State<MyReservationViewBody> createState() =>
      _MyReservationViewBodyState();
}

class _MyReservationViewBodyState
    extends State<MyReservationViewBody> {
  int selectedMethod = 0;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            buildMethodButton('الملغية', 2),
            buildMethodButton('الحالية', 1),
            buildMethodButton('السابقة', 0),
          ],
        ),
        SizedBox(height: 24),
        Expanded(
          child: GridView.builder(
            itemCount: 4,
            gridDelegate:
                SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                ),
            itemBuilder: (context, index) =>
                CustomReservationItem(),
          ),
        ),
      ],
    );
  }

  Widget buildMethodButton(String title, int index) {
    bool isSelected = selectedMethod == index;
    return Expanded(
      child: Padding(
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
      ),
    );
  }
}
