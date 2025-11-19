import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_27/controllers/TvshowController.dart';
import 'package:pas_mobile_11pplg2_27/models/tvshowModel.dart';
import 'package:pas_mobile_11pplg2_27/components/productdetail.dart';

class FavoriteItemCard extends StatelessWidget {
  final TvshowModel product;

  FavoriteItemCard({super.key, required this.product});

  final Tvshowcontroller c = Get.find<Tvshowcontroller>();

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
      child: ListTile(
        // Leading image
        leading: product.image != null
            ? ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: Image.network(
                  product.image!.medium,
                  width: 56,
                  height: 80,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      width: 56,
                      height: 80,
                      color: Colors.grey[300],
                      child: const Icon(Icons.tv),
                    );
                  },
                ),
              )
            : Container(
                width: 56,
                height: 80,
                color: Colors.grey[300],
                child: const Icon(Icons.tv),
              ),

        // Title
        title: Text(
          product.name,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),

        // Subtitle with genres and rating
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (product.genres.isNotEmpty)
              Text(
                product.genres.take(2).join(', '),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: Colors.grey[600],
                  fontSize: 12,
                ),
              ),
            const SizedBox(height: 4),
            Row(
              children: [
                const Icon(Icons.star, color: Colors.amber, size: 14),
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

        // Delete button
        trailing: IconButton(
          icon: const Icon(Icons.delete, color: Colors.red),
          onPressed: () async {
            final confirm = await Get.dialog<bool>(
              AlertDialog(
                title: const Text('Remove favorite'),
                content: Text('Remove "${product.name}" from favorites?'),
                actions: [
                  TextButton(
                    onPressed: () => Get.back(result: false),
                    child: const Text('Cancel'),
                  ),
                  TextButton(
                    onPressed: () => Get.back(result: true),
                    child: const Text('Remove'),
                  ),
                ],
              ),
            );

            if (confirm == true) {
              await c.toggleBookmark(product);
              Get.snackbar(
                'Removed',
                'Removed from favorites',
                snackPosition: SnackPosition.BOTTOM,
                duration: const Duration(seconds: 2),
              );
            }
          },
        ),

        onTap: () => showProductDetailDialog(context, product),
      ),
    );
  }
}