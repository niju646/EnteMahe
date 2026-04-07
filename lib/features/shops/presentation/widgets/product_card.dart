import 'package:flutter/material.dart';
import 'package:mahe/core/utils/urls/base_urls.dart';

class ProductCard extends StatelessWidget {
  final String? imageUrl;
  final String? productName;
  final String? offerPercentage;

  const ProductCard({
    super.key,
    this.imageUrl,
    this.productName,
    this.offerPercentage,
  });

  @override
  Widget build(BuildContext context) {
    final hasOffer = (offerPercentage ?? '').isNotEmpty;

    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFFFFFFF),
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(14),
                  ),
                  child: Image.network(
                    '${BaseUrls.media}/products/${imageUrl ?? ""}',
                    height: 150,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) => Container(
                      height: 120,
                      color: const Color(0xFFF5F2EE),
                      child: const Center(
                        child: Icon(
                          Icons.image_outlined,
                          color: Color(0xFF78716C),
                        ),
                      ),
                    ),
                  ),
                ),
                if (hasOffer)
                  Positioned(
                    top: 8,
                    left: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 7,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFDC2626),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        offerPercentage!,
                        style: const TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(10, 8, 10, 10),
            child: Text(
              productName ?? '',
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: Color(0xFF1C1917),
                height: 1.3,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
