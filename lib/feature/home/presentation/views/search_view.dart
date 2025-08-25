import 'package:flutter/material.dart';
import 'package:health/core/custom_app_bar.dart';
import 'package:health/feature/home/presentation/views/widgets/search_view_body.dart';

import 'home_view.dart';

class SearchView extends StatelessWidget {
  const SearchView({super.key});
  static const String routeName = '/search';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: const Text('ابحث عن طبيبك'),
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            Navigator.pushReplacementNamed(
              context,
              HomeView.routeName,
            );
          },
          icon: const Icon(
            Icons.arrow_back_ios_new_outlined,
            color: Colors.black,
          ),
        ),
      ),
      body: SearchViewBody(),
    );
  }
}
