import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

class CommonShopCard extends StatelessWidget {
  final String shopName;
  final String hours;
  final String imageUrl;
  final bool isOpen;
  final VoidCallback? onView;
  final VoidCallback? onCall;
  final VoidCallback? onTap;
  final int? shopId;

  const CommonShopCard({
    super.key,
    this.shopName = 'Family Shopping Center',
    this.hours = '09:30 AM – 07:00 PM',
    this.imageUrl = '',
    this.isOpen = true,
    this.onView,
    this.onCall,
    this.onTap,
    this.shopId,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: Color(0xFFFFFFFF),
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.07),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.03),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.horizontal(
                left: Radius.circular(18),
              ),
              child: SizedBox(
                width: 130,
                child: imageUrl.isNotEmpty
                    ? Hero(
                        tag: "shop_$shopId",
                        child: Image.network(
                          height: 140,
                          width: 150,
                          imageUrl,
                          fit: BoxFit.cover,
                          errorBuilder: (_, _, _) => _ImagePlaceholder(),
                        ),
                      )
                    : _ImagePlaceholder(),
              ),
            ),

            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(14, 14, 14, 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      shopName,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF1C1917),
                        height: 1.25,
                        letterSpacing: -0.2,
                      ),
                    ),

                    SizedBox(height: 10),
                    Row(
                      children: [
                        Icon(
                          LucideIcons.clock,
                          size: 13,
                          color: Color(0xFF78716C),
                        ),
                        const SizedBox(width: 5),
                        Expanded(
                          child: Text(
                            hours,
                            style: const TextStyle(
                              fontSize: 12,
                              color: Color(0xFF78716C),
                              fontWeight: FontWeight.w500,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 10),
                    Row(
                      children: [
                        _ActionButton(
                          icon: LucideIcons.eye,
                          label: 'View',
                          onTap: onView,
                          isPrimary: true,
                        ),
                        const SizedBox(width: 8),
                        _ActionButton(
                          icon: LucideIcons.phone,
                          label: 'Call',
                          onTap: onCall,
                          isPrimary: false,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ImagePlaceholder extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 150,
      height: 150,
      color: Color(0xFFFEF3C7),
      child: const Center(
        child: Icon(LucideIcons.store, size: 36, color: Color(0xFFD97706)),
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback? onTap;
  final bool isPrimary;

  const _ActionButton({
    required this.icon,
    required this.label,
    required this.isPrimary,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
        decoration: BoxDecoration(
          color: isPrimary ? Color(0xFFD97706) : Color(0xFFF5F2EE),
          borderRadius: BorderRadius.circular(10),
          border: isPrimary
              ? null
              : Border.all(color: Color(0xFFE7E2DC), width: 1),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 13,
              color: isPrimary ? Colors.white : Color(0xFF78716C),
            ),
            const SizedBox(width: 5),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: isPrimary ? Colors.white : Color(0xFF78716C),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
