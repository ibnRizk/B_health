import 'package:flutter/material.dart';
import 'package:health/feature/home/presentation/views/alerm_view.dart';

class HomeViewBodyHeader extends StatelessWidget {
  const HomeViewBodyHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 80,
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
            onPressed: () {},
            icon: Icon(Icons.search_outlined),
          ),
          Spacer(),
          Expanded(
            child: Column(
              children: [Text('اهلا بك'), Text('فهد محمد')],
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
