import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:health/core/helper_functions/shadow.dart';
import 'package:health/core/utils/app_assets.dart';
import 'package:health/core/utils/app_colors.dart';
import 'package:health/core/utils/font_stayles.dart';
import 'package:health/feature/home/presentation/views/widgets/custom_ring_bottom.dart';
import 'package:table_calendar/table_calendar.dart';

class DoctorBookViewBody extends StatefulWidget {
  const DoctorBookViewBody({super.key});

  @override
  State<DoctorBookViewBody> createState() =>
      _DoctorBookViewBodyState();
}

class _DoctorBookViewBodyState
    extends State<DoctorBookViewBody> {
  int selectedMethod = 0;
  int selectedbotton = 0;
  DateTime focusedDay = DateTime.now();
  DateTime? selectedDay;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        // 🔹 حل مشكلة overflow
        padding: const EdgeInsets.symmetric(
          horizontal: 8.0,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.end,
                    children: [
                      Row(
                        mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,
                        children: [
                          IconButton(
                            onPressed: () {},
                            icon: const Icon(
                              Icons.favorite_border,
                            ),
                          ),
                          Text(
                            'محمد احمد ابو الوفي',
                            style: TextStyle(
                              fontSize: 16.sp,
                              fontWeight: FontWeight.bold,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                      Text(
                        'طبيب اطفال',
                        style: FontStyles.font14normal
                            .copyWith(
                              color: AppColors.primaryColor,
                            ),
                      ),
                      SizedBox(height: 8.h),
                      Row(
                        children: [
                          buildMethodButton('الجوال', 0),
                          buildMethodButton('واتساب', 1),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 8.w),
                Image.asset(
                  'assets/icons/doktor.png',
                  width: 112.w,
                  height: 120.h,
                  fit: BoxFit.cover,
                ),
              ],
            ),

            SizedBox(height: 28.h),
            Padding(
              padding: const EdgeInsets.only(right: 8.0),
              child: Text(
                'إختر الخدمة',
                style: FontStyles.font16bold,
              ),
            ),
            SizedBox(height: 16.h),
            Row(
              children: [
                buildMethodBu('استشارة', 2),
                buildMethodBu('استشارة', 1),
                buildMethodBu('استشارة', 0),
              ],
            ),
            SizedBox(height: 16.h),
            Padding(
              padding: const EdgeInsets.only(right: 8.0),
              child: Text(
                'إختر التاريخ',
                style: FontStyles.font16bold,
              ),
            ),

            Container(
              margin: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 6,
                    offset: Offset(0, 3),
                  ),
                ],
              ),
              child: TableCalendar(
                focusedDay: DateTime.now(),
                firstDay: DateTime.utc(2020, 1, 1),
                lastDay: DateTime.utc(2030, 12, 31),
                startingDayOfWeek:
                    StartingDayOfWeek.saturday,
                rowHeight: 40,
                daysOfWeekHeight: 32,

                headerStyle: const HeaderStyle(
                  titleCentered: true,
                  formatButtonVisible: false,
                  headerPadding: EdgeInsets.symmetric(
                    vertical: 12,
                  ),
                  titleTextStyle: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey, // الشهر رمادي
                  ),
                  leftChevronIcon: Icon(
                    Icons.chevron_left,
                    color: Colors.grey,
                  ),
                  rightChevronIcon: Icon(
                    Icons.chevron_right,
                    color: Colors.grey,
                  ),
                  decoration: BoxDecoration(
                    color:
                        Colors.white, // خلفية الهيدر بيضاء
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(20),
                    ),
                  ),
                ),

                daysOfWeekStyle: DaysOfWeekStyle(
                  weekdayStyle: TextStyle(
                    color: Colors.blue.shade600,
                    fontWeight: FontWeight.w600,
                  ),
                  weekendStyle: TextStyle(
                    color: Colors.blue.shade600,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                calendarStyle: CalendarStyle(
                  defaultTextStyle: const TextStyle(
                    color: Colors.black87,
                    fontSize: 16,
                  ),
                  weekendTextStyle: const TextStyle(
                    color: Colors.black87,
                    fontSize: 16,
                  ),
                  todayDecoration: BoxDecoration(
                    color: Colors.blue.shade100,
                    shape: BoxShape.circle,
                  ),
                  todayTextStyle: TextStyle(
                    color: Colors.blue.shade800,
                    fontWeight: FontWeight.bold,
                  ),
                  selectedDecoration: BoxDecoration(
                    color: Colors.blue, // لون اليوم المختار
                    shape: BoxShape.circle,
                  ),
                  selectedTextStyle: const TextStyle(
                    color: Colors.white,
                  ),
                  outsideDaysVisible: false,
                ),

                selectedDayPredicate: (day) =>
                    isSameDay(day, DateTime.now()),
              ),
            ),

            SizedBox(height: 16.h),
            Text('إختر الوقت'),
            Text(
              'سيتم فتح الوقت عند اختيار التاريخ المتاح',
              style: FontStyles.font14normal.copyWith(
                color: Colors.red,
              ),
            ),
            SizedBox(
              height: 100.h,
            ), // 🔹 مسافة كافية فوق الزر الثابت
          ],
        ),
      ),

      // زر ثابت في الأسفل
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: CustomRingBottom(onpressed: () {}),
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
          width: 105.w,
          height: 40.h,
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

  Widget buildMethodBu(String title, int index) {
    bool isSelected = selectedbotton == index;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: GestureDetector(
        onTap: () {
          setState(() {
            selectedbotton = index;
          });
        },
        child: Container(
          width: 105.w,
          height: 45.h,
          decoration: BoxDecoration(
            boxShadow: AppFunctions.generalBoxShadow2,
            color: isSelected
                ? AppColors.primaryColor
                : Colors.white,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                children: const [
                  Text('كشف'),
                  Text('100 ريال'),
                ],
              ),
              SizedBox(width: 4.w),
              Image.asset(
                'assets/icons/doctor_service1.png',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:health/core/helper_functions/shadow.dart';
// import 'package:health/core/utils/app_assets.dart';
// import 'package:health/core/utils/app_colors.dart';
// import 'package:health/core/utils/font_stayles.dart';
// import 'package:health/feature/home/presentation/views/widgets/custom_ring_bottom.dart';
// import 'package:table_calendar/table_calendar.dart';

// class DoctorBookViewBody extends StatefulWidget {
//   const DoctorBookViewBody({super.key});

//   @override
//   State<DoctorBookViewBody> createState() =>
//       _DoctorBookViewBodyState();
// }

// class _DoctorBookViewBodyState
//     extends State<DoctorBookViewBody> {
//   int selectedMethod = 0;
//   int selectedbotton = 0;
//   DateTime focusedDay = DateTime.now();
//   DateTime? selectedDay;
//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 8.0),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.end,
//         children: [
//           Row(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment:
//                       CrossAxisAlignment.end,
//                   children: [
//                     Row(
//                       mainAxisAlignment:
//                           MainAxisAlignment.spaceBetween,
//                       children: [
//                         IconButton(
//                           onPressed: () {},
//                           icon: Icon(Icons.favorite_border),
//                         ),
//                         Text(
//                           'محمد احمد ابو الوفي',
//                           style: TextStyle(
//                             fontSize: 16.sp,
//                             fontWeight: FontWeight.bold,
//                           ),
//                           overflow: TextOverflow.ellipsis,
//                         ),
//                       ],
//                     ),
//                     Text(
//                       'طبيب اطفال',
//                       style: FontStyles.font14normal
//                           .copyWith(
//                             color: AppColors.primaryColor,
//                           ),
//                     ),
//                     SizedBox(height: 8.h),
//                     Row(
//                       children: [
//                         buildMethodButton('الجوال', 0),
//                         buildMethodButton('واتساب', 1),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//               SizedBox(width: 8.w),
//               Image.asset(
//                 'assets/icons/doktor.png',
//                 width: 112.w,
//                 height: 120.h,
//                 fit: BoxFit.cover,
//               ),
//             ],
//           ),

//           SizedBox(height: 28.h),
//           Padding(
//             padding: const EdgeInsets.only(right: 8.0),
//             child: Text(
//               'إختر الخدمة',
//               style: FontStyles.font16bold,
//             ),
//           ),
//           SizedBox(height: 16.h),
//           Row(
//             children: [
//               buildMethodBu('استشارة', 2),
//               buildMethodBu('استشارة', 1),
//               buildMethodBu('استشارة', 0),
//             ],
//           ),
//           SizedBox(height: 16.h),
//           Padding(
//             padding: const EdgeInsets.only(right: 8.0),
//             child: Text(
//               'إختر التاريخ',
//               style: FontStyles.font16bold,
//             ),
//           ),
//           TableCalendar(
//             rowHeight: 35,
//             focusedDay: DateTime.now(),
//             firstDay: DateTime.utc(2020, 1, 1),
//             lastDay: DateTime.utc(2030, 12, 31),
//             startingDayOfWeek: StartingDayOfWeek.saturday,
//             daysOfWeekHeight: 28.h,

//             headerStyle: HeaderStyle(
//               titleCentered: true,
//               formatButtonVisible: false,
//               titleTextStyle: TextStyle(
//                 fontSize: 20,
//                 fontWeight: FontWeight.bold,
//                 color: Colors.blue.shade600,
//               ),
//               leftChevronIcon: Icon(
//                 Icons.chevron_left,
//                 color: Colors.blue,
//               ),
//               rightChevronIcon: Icon(
//                 Icons.chevron_right,
//                 color: Colors.blue,
//               ),
//               decoration: BoxDecoration(
//                 color: Colors.grey.shade100,
//                 borderRadius: BorderRadius.vertical(
//                   top: Radius.circular(24),
//                 ),
//               ),
//             ),

//             daysOfWeekStyle: DaysOfWeekStyle(
//               weekdayStyle: TextStyle(
//                 color: Colors.blue.shade600,
//                 fontWeight: FontWeight.w600,
//               ),
//               weekendStyle: TextStyle(
//                 color: Colors.blue.shade600,
//                 fontWeight: FontWeight.w600,
//               ),
//             ),

//             calendarStyle: CalendarStyle(
//               defaultTextStyle: TextStyle(
//                 color: Colors.black87,
//                 fontSize: 16,
//               ),
//               weekendTextStyle: TextStyle(
//                 color: Colors.black87,
//                 fontSize: 16,
//               ),
//               todayDecoration: BoxDecoration(
//                 color: Colors.blue.shade100,
//                 shape: BoxShape.circle,
//               ),
//               todayTextStyle: TextStyle(
//                 color: Colors.blue.shade800,
//                 fontWeight: FontWeight.bold,
//               ),
//               outsideDaysVisible: false,
//             ),
//           ),

//           SizedBox(height: 16.h),
//           Text('إختر الوقت'),
//           Text(
//             'سيتم فتح الوقت عند اختيار التاريخ المتاح',
//             style: FontStyles.font14normal.copyWith(
//               color: Colors.red,
//             ),
//           ),
//           SizedBox(height: 16.h),
//           Align(
//             alignment: Alignment.bottomCenter,
//             child: CustomRingBottom(onpressed: () => {}),
//           ),
//           SizedBox(height: 16.h),
//         ],
//       ),
//     );
//   }

//   Widget buildMethodButton(String title, int index) {
//     bool isSelected = selectedMethod == index;
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 4),
//       child: GestureDetector(
//         onTap: () {
//           setState(() {
//             selectedMethod = index;
//           });
//         },
//         child: Container(
//           width: 105.w,
//           height: 40.h,
//           decoration: BoxDecoration(
//             boxShadow: AppFunctions.generalBoxShadow2,

//             color: isSelected
//                 ? AppColors.primaryColor
//                 : Colors.white,
//             borderRadius: BorderRadius.circular(8),
//           ),
//           child: Center(
//             child: Text(
//               title,
//               style: FontStyles.font16normal.copyWith(
//                 color: isSelected
//                     ? Colors.white
//                     : Colors.black,
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget buildMethodBu(String title, int index) {
//     bool isSelected = selectedbotton == index;
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 4),
//       child: GestureDetector(
//         onTap: () {
//           setState(() {
//             selectedbotton = index;
//           });
//         },
//         child: Container(
//           width: 105.w,
//           height: 45.h,
//           decoration: BoxDecoration(
//             boxShadow: AppFunctions.generalBoxShadow2,

//             color: isSelected
//                 ? AppColors.primaryColor
//                 : Colors.white,
//             borderRadius: BorderRadius.circular(8),
//           ),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.end,
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Column(
//                 children: [Text('كشف'), Text('100 ريال')],
//               ),
//               SizedBox(width: 4.w),
//               Image.asset(
//                 'assets/icons/doctor_service1.png',
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
