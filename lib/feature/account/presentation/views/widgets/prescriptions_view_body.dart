import 'package:flutter/material.dart';
import 'package:health/feature/account/presentation/views/widgets/custom_prescription_item.dart';

class PrescriptionsViewBody extends StatelessWidget {
  const PrescriptionsViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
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
                CustomPrescriptionItem(),
          ),
        ),
      ],
    );
  }
}
