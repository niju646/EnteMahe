import 'package:flutter/material.dart';

class AreaCard extends StatelessWidget {
  final String title;
  final bool isSelected;
  final VoidCallback? onTap;

  const AreaCard({
    super.key,
    required this.title,
    this.isSelected = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 10),
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),

          decoration: BoxDecoration(
            color: isSelected ? Color(0xFFD97706) : Colors.white,
            borderRadius: BorderRadius.circular(25),

            border: Border.all(
              color: isSelected ? Color(0xFFD97706) : Colors.grey.shade300,
            ),

            boxShadow: [
              BoxShadow(
                color: isSelected
                    ? Color(0xFFD97706).withAlpha(30)
                    : Colors.black.withAlpha(8),
                blurRadius: isSelected ? 12 : 6,
                spreadRadius: isSelected ? 2 : 1,
                offset: const Offset(0, 3),
              ),
            ],
          ),

          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Optional dot indicator
              if (isSelected)
                Container(
                  width: 6,
                  height: 6,
                  margin: const EdgeInsets.only(right: 6),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                ),

              Text(
                title.trim(),
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: isSelected ? Colors.white : Colors.black87,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
