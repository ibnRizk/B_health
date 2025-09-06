import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:health/core/helper_functions/shadow.dart';
import 'package:health/core/utils/font_stayles.dart';
import 'package:health/feature/doctors/presentation/views/widgets/medical_services_doctor.dart';

class MediclaItem extends StatelessWidget {
  const MediclaItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          decoration: BoxDecoration(
            boxShadow: AppFunctions.generalBoxShadow2,
          ),
          child: GestureDetector(
            onTap: () {
              Navigator.pushReplacementNamed(
                context,
                MedicalServicesDoctor.routeName,
              );
            },
            child: Container(
              width: 82.w,
              height: 82.h,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Color(0x0A000000),
                    blurRadius: 4,
                    offset: Offset(0, 4),
                    spreadRadius: 0,
                  ),
                ],
              ),
              child: Image.asset('assets/icons/cat1.png'),
            ),
          ),
        ),
        SizedBox(height: 4),
        Text('طب الاسنان', style: FontStyles.font16bold),
      ],
    );
  }
}
