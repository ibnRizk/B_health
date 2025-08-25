import 'package:flutter/material.dart';
import 'package:health/core/custom_text_field.dart';
import 'package:health/core/utils/app_colors.dart';
import 'package:health/core/utils/font_stayles.dart';
import 'package:health/feature/auth/presentation/views/widgets/custom_button.dart';
import 'package:health/feature/home/presentation/views/widgets/custom_circle.dart';

class AccountDetailsViewBody extends StatelessWidget {
  const AccountDetailsViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 16,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text('الهوية الوطنية/ الإقامة'),
          SizedBox(height: 6),
          CustomTextField(hintText: '6549949494256988'),
          SizedBox(height: 16),
          Text('الاسم بالكامل'),
          SizedBox(height: 6),
          CustomTextField(
            hintText: 'فهد محمد محمد فهد',
            image: Image.asset(
              'assets/icons/phone_field.png',
            ),
          ),
          SizedBox(height: 16),
          Text('الهاتف'),
          SizedBox(height: 6),
          CustomTextField(hintText: '+0201564964'),
          SizedBox(height: 16),
          Text('معلوماتك'),
          SizedBox(height: 6),
          SizedBox(
            height: 55,
            child: Row(
              children: [
                Expanded(
                  flex: 5,
                  child: CustomTextField(
                    hintText: '1988',
                    textAlign: TextAlign.center,
                  ),
                ),

                Expanded(
                  flex: 2,
                  child: CustomTextField(
                    hintText: '6',
                    textAlign: TextAlign.center,
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: CustomTextField(
                    hintText: '13',
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text('انثي', style: FontStyles.font14normal),
              SizedBox(width: 6),
              CustomCircle(isSelected: false, size: 25),
              SizedBox(width: 21),
              Text('ذكر'),
              SizedBox(width: 6),
              CustomCircle(isSelected: true, size: 25),
              SizedBox(width: 8),
            ],
          ),
          SizedBox(height: 16),
          CustomTextField(
            hintText: 'مصري',
            image: Image.asset(
              'assets/icons/phone_field.png',
            ),
          ),
          SizedBox(height: 16),
          CustomTextField(
            hintText: 'معلم صف اول',
            image: Image.asset(
              'assets/icons/phone_field.png',
            ),
          ),
          Spacer(),
          CustomButton(
            text: 'حفظ التعديلات',
            color: AppColors.primaryColor,
            textColor: Colors.white,
          ),
          SizedBox(height: 24),
        ],
      ),
    );
  }
}
