import 'package:flutter/material.dart';

import '../login_view.dart';
import 'custom_logo.dart';

class LoginViewBodyHeader extends StatelessWidget {
  const LoginViewBodyHeader({
    super.key,
    required this.title,
  });
  final String title;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(height: 150),
            IconButton(
              onPressed: () {
                Navigator.pushReplacementNamed(
                  context,
                  LoginView.routeName,
                );
              },
              icon: Icon(Icons.arrow_back_ios_new_outlined),
            ),
            Text(
              title,
              style: TextStyle(
                fontSize: 20,
                color: Colors.black,
              ),
            ),
          ],
        ),
        CustomLogo(),
      ],
    );
  }
}
