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
      appBar: AppBar(title: const Text('')),

      body: Obx(() {
        final favs = c.favoriteProducts;

        if (favs.isEmpty) {
          return const Center(child: Text('No favorites yet'));
        }

        return ListView.separated(
          padding: const EdgeInsets.all(8),
          itemCount: favs.length,
          separatorBuilder: (_, __) => const Divider(),
          itemBuilder: (_, i) {
            return FavoriteItemCard(product: favs[i]);
          },
        );
      }),
    );
  }
}
