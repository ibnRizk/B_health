import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:health/core/utils/app_assets.dart';
import 'package:health/feature/account/presentation/views/account_deatails_view.dart';
import 'package:health/feature/account/presentation/views/favourite_doctors_view.dart';
import 'package:health/feature/account/presentation/views/medical_test_view.dart';
import 'package:health/feature/account/presentation/views/my_reservation_view.dart';
import 'package:health/feature/account/presentation/views/prescriptions_view.dart';
import 'account_item.dart';

class MyAccountViewBody extends StatelessWidget {
  const MyAccountViewBody({super.key});
  static const List<Map<String, dynamic>> accountItems = [
    {
      "title": "الأطباء المفضلين",
      "image": AppAssets.faveDoctorIcon,
      "route": FavouriteDoctorsView.routeName,
    },
    {
      "title": "حجوزاتي",
      "image": AppAssets.myReservationIcon,
      "route": MyReservationView.routeName,
    },
    {
      "title": "روشتاتي",
      "image": 'assets/icons/fezita_icon.png',
      "route": PrescriptionsView.routeName,
    },
    {
      "title": "فحوصات طبية",
      "image": 'assets/icons/medical_test_image.png',
      "route": MedicalTestView.routeName,
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          SizedBox(
            height: 80,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ElevatedButton(
                  onPressed: () {
                    Navigator.pushReplacementNamed(
                      context,
                      AccountDeatails.routeName,
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                    ),
                    side: BorderSide(color: Colors.blue),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                        8,
                      ),
                    ),
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.blue,
                  ),
                  child: const Text('تعديل الحساب الشخصي'),
                ),
                Spacer(),
                Expanded(
                  child: Column(
                    children: [
                      Text('اهلا بك'),
                      Text('فهد محمد'),
                    ],
                  ),
                ),
                Container(
                  margin: EdgeInsets.zero,
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(
                          0.1,
                        ),
                        blurRadius: 6,
                        offset: Offset(0, 3),
                      ),
                    ],
                    shape: BoxShape.circle,
                    color: Colors.white,
                  ),
                  child: Center(
                    child: Image.asset(
                      AppAssets.avatar,

                      height: 40.h,
                      width: 40.w,
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 32),
          Expanded(
            child: GridView.builder(
              gridDelegate:
                  SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 16,
                    crossAxisSpacing: 13,
                  ),

              itemBuilder: (context, index) => AccountItem(
                image: accountItems[index]['image'],
                title: accountItems[index]['title'],

                onTap: () {
                  if (index == 0) {
                    Navigator.pushReplacementNamed(
                      context,
                      FavouriteDoctorsView.routeName,
                    );
                  } else if (index == 1) {
                    Navigator.pushReplacementNamed(
                      context,
                      MyReservationView.routeName,
                    );
                  } else if (index == 2) {
                    Navigator.pushReplacementNamed(
                      context,
                      PrescriptionsView.routeName,
                    );
                  } else {
                    Navigator.pushReplacementNamed(
                      context,
                      MedicalTestView.routeName,
                    );
                  }
                },
              ),
              itemCount: accountItems.length,
            ),
          ),
        ],
      ),
    );
  }
}
