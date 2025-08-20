import 'package:flutter/material.dart';
import 'package:health/feature/home/presentation/views/widgets/medical_services_doctor.dart';

class MediclaItem extends StatelessWidget {
  const MediclaItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Material(
          elevation: 8,
          borderRadius: BorderRadius.circular(16),
          child: GestureDetector(
            onTap: () {
              Navigator.pushReplacementNamed(
                context,
                MedicalServicesDoctor.routeName,
              );
            },
            child: Container(
              width: 82,
              height: 82,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Image.asset('assets/icons/cat2.png'),
            ),
          ),
        ),
        SizedBox(height: 4),
        Text(
          'طب الاسنان',
          style: TextStyle(
            fontSize: 16,
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
