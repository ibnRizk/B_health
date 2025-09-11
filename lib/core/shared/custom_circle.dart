import 'package:flutter/material.dart';

class CustomCircle extends StatelessWidget {
  final bool isSelected;
  final double size;
  final VoidCallback? onTap;

  const CustomCircle({
    super.key,
    required this.isSelected,
    this.size = 24,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: Colors.blue, width: 3),
          color: Colors.white,
        ),
        child: isSelected
            ? Center(
                child: Container(
                  width: size * 0.6,
                  height: size * 0.6,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.blue,
                  ),
                ),
              )
            : null,
      ),
    );
  }
}
