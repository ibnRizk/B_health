import 'package:flutter/material.dart';
import 'package:health/feature/home/presentation/views/doctors_view.dart';
import 'package:health/feature/home/presentation/views/medical_services_view.dart';
import 'package:health/feature/home/presentation/views/my_account_view.dart';
import 'package:health/feature/home/presentation/views/other_view.dart';
import 'package:health/feature/home/presentation/views/widgets/home_view_body.dart';

class CustomNavBarScreen extends StatefulWidget {
  const CustomNavBarScreen({super.key});

  @override
  State<CustomNavBarScreen> createState() =>
      _CustomNavBarScreenState();
}

class _CustomNavBarScreenState
    extends State<CustomNavBarScreen> {
  int _selectedIndex = 2;

  final List<Widget> _pages = [
    OtherView(),
    MyAccountView(),
    HomeViewBody(),
    MedicalServicesView(),
    DoctorsView(),
  ];

  final List<Map<String, dynamic>> _items = [
    {"icon": Icons.more_horiz, "label": "المزيد"},
    {"icon": Icons.person, "label": "حسابي"},
    {"icon": Icons.home, "label": "الرئيسية"},
    {"icon": Icons.medical_services, "label": "خدمات طبية"},
    {"icon": Icons.people, "label": "الأطباء"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 8,
        ),
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(50),
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 8,
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment:
                MainAxisAlignment.spaceAround,
            children: List.generate(_items.length, (index) {
              bool isSelected = _selectedIndex == index;
              return GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedIndex = index;
                  });
                },
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: EdgeInsets.all(16),
                      decoration: isSelected
                          ? BoxDecoration(
                              color: Colors.cyan,
                              shape: BoxShape.circle,
                            )
                          : null,
                      child: Icon(
                        _items[index]['icon'],
                        color: isSelected
                            ? Colors.white
                            : Colors.grey,
                        size: 32,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      _items[index]['label'],
                      style: TextStyle(
                        color: isSelected
                            ? Colors.cyan
                            : Colors.grey,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}
