import 'package:flutter/material.dart';
import 'package:health/core/utils/font_stayles.dart';
import 'package:health/feature/home/presentation/views/alerm_view.dart';
import 'package:health/feature/home/presentation/views/search_view.dart';

class HomeViewBodyHeader extends StatelessWidget {
  const HomeViewBodyHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          IconButton(
            onPressed: () {
              Navigator.pushReplacementNamed(
                context,
                AlermView.routeName,
              );
            },
            icon: Icon(Icons.alarm_add_outlined),
          ),
          IconButton(
            onPressed: () {
              Navigator.pushReplacementNamed(
                context,
                SearchView.routeName,
              );
            },
            icon: Icon(Icons.search_outlined),
          ),
          Spacer(),
          Expanded(
            child: Column(
              children: [
                Text(
                  'اهلا بك',
                  style: FontStyles.font14normal,
                ),
                Text(
                  'فهد محمد',
                  style: FontStyles.font14normal,
                ),
              ],
            ),
          ),
          Container(
            margin: EdgeInsets.zero,
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.grey,
            ),
            child: Icon(Icons.person, size: 40),
          ),
        ],
      ),
    );
  }
}
