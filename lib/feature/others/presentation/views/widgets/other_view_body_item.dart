import 'package:flutter/material.dart';

class OtherViewBodyItem extends StatelessWidget {
  const OtherViewBodyItem({
    super.key,
    required this.ontap,
    required this.title,
    required this.image,
  });
  final void Function() ontap;
  final String title;
  final String image;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: ontap,
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 6),
        padding: EdgeInsets.symmetric(horizontal: 6),
        width: double.infinity,
        height: 55,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 1,
              offset: Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            Icon(Icons.arrow_back_ios_new_outlined),
            Spacer(),
            Text(
              title,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(width: 11),
            Image.asset(image, width: 24, height: 24),
          ],
        ),
      ),
    );
  }
}
