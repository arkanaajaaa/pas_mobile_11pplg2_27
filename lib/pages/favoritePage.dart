import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_27/components/favoriteshow.dart';
import 'package:pas_mobile_11pplg2_27/controllers/TvshowController.dart';

class FavoritesPage extends StatelessWidget {
  FavoritesPage({super.key});

  final Tvshowcontroller c = Get.find<Tvshowcontroller>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() {
        final favs = c.favoriteProducts;

        if (favs.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.favorite_border,
                  size: 64,
                  color: Colors.grey[400],
                ),
                const SizedBox(height: 16),
                Text(
                  'No favorites yet',
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.grey[600],
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Add TV shows to your favorites\nto see them here',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.grey[500],
                  ),
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(8),
          itemCount: favs.length,
          itemBuilder: (_, i) {
            return FavoriteItemCard(product: favs[i]);
          },
        );
      }),
    );
  }
}