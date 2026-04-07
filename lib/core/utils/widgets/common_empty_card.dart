import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

class CommonEmptyCard extends StatelessWidget {
  final String? title;
  final String? subtitle;
  final IconData? icon;
  final VoidCallback? onRetry;
  final String? retryLabel;

  const CommonEmptyCard({
    super.key,
    this.title,
    this.subtitle,
    this.icon,
    this.onRetry,
    this.retryLabel,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Icon bubble
        Container(
          width: 64,
          height: 64,
          decoration: BoxDecoration(
            color: const Color(0xFFFEF3C7),
            shape: BoxShape.circle,
          ),
          child: Icon(
            icon ?? LucideIcons.inbox,
            size: 28,
            color: const Color(0xFFD97706),
          ),
        ),

        const SizedBox(height: 16),

        // Title
        Text(
          title ?? 'Nothing here yet',
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w700,
            color: Color(0xFF1C1917),
          ),
        ),

        const SizedBox(height: 6),

        // Subtitle
        Text(
          subtitle ?? 'Check back later for updates.',
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w400,
            color: Color(0xFF78716C),
            height: 1.5,
          ),
        ),

        // Retry button (optional)
        if (onRetry != null) ...[
          const SizedBox(height: 20),
          GestureDetector(
            onTap: onRetry,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 9),
              decoration: BoxDecoration(
                color: const Color(0xFFD97706),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                retryLabel ?? 'Try again',
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }
}
