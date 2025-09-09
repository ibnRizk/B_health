import 'package:flutter/material.dart';
import 'package:health/core/helper_functions/shadow.dart';
import 'package:health/core/utils/font_stayles.dart';

class CustomDropdownButton extends StatelessWidget {
  final String label;
  final String? selectedValue;
  final List<String> items;
  final ValueChanged<String> onChanged;

  const CustomDropdownButton({
    super.key,
    required this.label,
    required this.selectedValue,
    required this.items,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        // إخفاء الكيبورد قبل فتح الـ BottomSheet
        FocusScope.of(context).unfocus();

        final String?
        value = await showModalBottomSheet<String>(
          context: context,
          isScrollControlled: true,
          backgroundColor:
              Colors.transparent, // ممكن نخليها شفافة
          builder: (context) {
            return Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(
                  context,
                ).viewInsets.bottom,
              ),
              child: Container(
                height: 300,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(16),
                  ),
                ),
                child: ListView.separated(
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior
                          .onDrag,
                  itemCount: items.length,
                  separatorBuilder: (_, __) =>
                      Divider(height: 1),
                  itemBuilder: (_, index) {
                    return ListTile(
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      leading: Container(
                        width: 20,
                        height: 20,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: Colors.grey.shade400,
                          ),
                        ),
                        child: selectedValue == items[index]
                            ? Icon(
                                Icons.check,
                                size: 14,
                                color: Colors.blue,
                              )
                            : null,
                      ),
                      title: Text(
                        items[index],
                        style: FontStyles.font14normal,
                      ),
                      onTap: () => Navigator.pop(
                        context,
                        items[index],
                      ),
                    );
                  },
                ),
              ),
            );
          },
        );

        if (value != null) onChanged(value);
      },
      child: Container(
        height: 50,
        padding: EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: AppFunctions.generalBoxShadow2,
          border: Border.all(color: Colors.grey.shade300),
        ),
        alignment: Alignment.centerRight,
        child: Text(
          selectedValue ?? label,
          style: FontStyles.font16normal,
        ),
      ),
    );
  }
}
