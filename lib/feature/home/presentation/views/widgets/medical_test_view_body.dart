import 'package:flutter/material.dart';

import 'custom_medical_test_item.dart';

class MedicalTestViewBody extends StatefulWidget {
  const MedicalTestViewBody({super.key});

  @override
  State<MedicalTestViewBody> createState() =>
      _MedicalTestViewBodyState();
}

class _MedicalTestViewBodyState
    extends State<MedicalTestViewBody> {
  int selectedMethod = 0;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          Row(
            children: [
              buildMethodButton('التحاليل', 1),
              buildMethodButton('الاشعه', 0),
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
                  CustomMedicalTestItem(
                    index: selectedMethod,
                  ),
            ),
          ),
        ],
      ),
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
