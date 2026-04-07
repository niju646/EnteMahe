import 'package:flutter/material.dart';

class CategoryContainer extends StatelessWidget {
  final Color borderColor;
  final Color shadowColor;
  final Widget widget;
  final VoidCallback? onTap;
  const CategoryContainer({
    super.key,
    required this.borderColor,
    required this.shadowColor,
    required this.widget,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 80,
        height: 80,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: borderColor),
          boxShadow: [
            BoxShadow(
              color: shadowColor,
              blurRadius: 4,
              offset: Offset(0, 2),
              spreadRadius: 2,
            ),
          ],
        ),
        child: widget,
      ),
    );
  }
}
