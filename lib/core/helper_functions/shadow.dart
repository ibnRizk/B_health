import 'dart:math';

import 'package:flutter/material.dart';

class AppFunctions {
  static List<BoxShadow> generalBoxShadow = [
    BoxShadow(
      color: Colors.grey[200]!,
      spreadRadius: 2,
      blurRadius: 5,
      offset: const Offset(0, 3),
    ),
    BoxShadow(
      color: Colors.grey[200]!,
      spreadRadius: 2,
      blurRadius: 5,
      offset: Offset(3, 0),
    ),
    BoxShadow(
      color: Colors.grey[200]!,
      spreadRadius: 2,
      blurRadius: 5,
      offset: Offset(-3, 0),
    ),
    BoxShadow(
      color: Colors.grey[200]!,
      spreadRadius: 2,
      blurRadius: 5,
      offset: Offset(0, -3),
    ),
  ];
  static List<BoxShadow> generalBoxShadow2 = [
    BoxShadow(
      color: Colors.grey[100]!,
      spreadRadius: 2,
      blurRadius: 5,
      offset: const Offset(0, 3),
    ),
    BoxShadow(
      color: Colors.grey[100]!,
      spreadRadius: 2,
      blurRadius: 5,
      offset: Offset(3, 0),
    ),
    BoxShadow(
      color: Colors.grey[100]!,
      spreadRadius: 2,
      blurRadius: 5,
      offset: Offset(-3, 0),
    ),
    BoxShadow(
      color: Colors.grey[100]!,
      spreadRadius: 2,
      blurRadius: 5,
      offset: Offset(0, -3),
    ),
  ];
  static bool isTablet(BuildContext context) {
    var size = MediaQuery.of(context).size;
    var diagonal = sqrt(
      (size.width * size.width) +
          (size.height * size.height),
    );
    return diagonal >= 1100;
  }
}
