import 'package:flutter/material.dart';

class FontStyles {
  static TextStyle font18bold = TextStyle(
    fontSize: 18.sp,
    color: Colors.black,
    fontWeight: FontWeight.bold,
  );
  static TextStyle font16bold = TextStyle(
    fontSize: 16.sp,
    color: Colors.black,
    fontWeight: FontWeight.bold,
  );
  static TextStyle font14bold = TextStyle(
    fontSize: 14.sp,
    color: Colors.black,
    fontWeight: FontWeight.bold,
  );
  static TextStyle font16normal = TextStyle(
    fontSize: 16.sp,
    color: Colors.black,
  );
  static TextStyle subTitle = TextStyle(
    fontSize: 14.sp,
    color: Colors.grey,
  );
  static TextStyle font14normal = TextStyle(
    fontSize: 14.sp,
    color: Colors.black,
  );
}

extension on int {
  get sp => null;
}
