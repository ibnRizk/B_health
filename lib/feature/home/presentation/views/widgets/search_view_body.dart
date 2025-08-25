import 'package:flutter/material.dart';
import 'package:health/core/custom_search_text_field.dart';
import 'package:health/core/utils/app_assets.dart';
import 'package:health/core/utils/app_colors.dart';

class SearchViewBody extends StatelessWidget {
  const SearchViewBody({super.key});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          CustomSearchTextField(
            controller: TextEditingController(),
            onSearch: () {},
          ),
          SizedBox(height: 24),
          Divider(
            color: Colors.grey.shade300,
            height: 1,
            thickness: 1,
          ),
          SizedBox(height: 8),
          Text(
            'نتائج البحث',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: AppColors.primaryColor,
            ),
          ),
          SizedBox(height: 64),
          Align(
            alignment: Alignment.center,
            child: Column(
              children: [
                Image.asset(
                  AppAssets.emptySearch,
                  width: 122,
                  height: 199,
                ),
                Text(
                  'لايوجد طبيب بهذا الاسم',
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
