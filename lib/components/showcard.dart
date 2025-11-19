import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_27/controllers/TvshowController.dart';
import 'package:pas_mobile_11pplg2_27/models/tvshowModel.dart';

class ProductCard extends StatelessWidget {
  final TvshowModel product;
  final VoidCallback? onDetail;

  ProductCard({super.key, required this.product, this.onDetail});

  final Tvshowcontroller c = Get.find<Tvshowcontroller>();

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Image
          Expanded(
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(8)),
              child: product.image != null
                  ? Image.network(
                      product.image!.medium,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          color: Colors.grey[300],
                          child: const Icon(Icons.tv, size: 50, color: Colors.grey),
                        );
                      },
                      loadingBuilder: (context, child, loadingProgress) {
                        if (loadingProgress == null) return child;
                        return Center(
                          child: CircularProgressIndicator(
                            value: loadingProgress.expectedTotalBytes != null
                                ? loadingProgress.cumulativeBytesLoaded /
                                    loadingProgress.expectedTotalBytes!
                                : null,
                          ),
                        );
                      },
                    )
                  : Container(
                      color: Colors.grey[300],
                      child: const Icon(Icons.tv, size: 50, color: Colors.grey),
                    ),
            ),
          ),

          // Title
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 4),
                // Rating
                Row(
                  children: [
                    const Icon(Icons.star, color: Colors.amber, size: 16),
                    const SizedBox(width: 4),
                    Text(
                      product.rating.average?.toString() ?? 'N/A',
                      style: TextStyle(
                        color: Colors.grey[600],
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Bottom Buttons
          ButtonBar(
            alignment: MainAxisAlignment.spaceBetween,
            buttonPadding: EdgeInsets.zero,
            children: [
              // Favorite button
              Obx(() {
                bool bookmarked = c.isBookmarked(product.id);
                return IconButton(
                  icon: Icon(
                    bookmarked ? Icons.favorite : Icons.favorite_border,
                    color: bookmarked ? Colors.red : null,
                  ),
                  onPressed: () async {
                    await c.toggleBookmark(product);
                    Get.snackbar(
                      bookmarked ? 'Removed' : 'Saved',
                      bookmarked
                          ? 'Removed from favorites'
                          : 'Saved to favorites',
                      snackPosition: SnackPosition.BOTTOM,
                      duration: const Duration(seconds: 2),
                    );
                  },
                );
              }),

              // Details button
              TextButton(
                onPressed: onDetail,
                child: const Text('Details'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}