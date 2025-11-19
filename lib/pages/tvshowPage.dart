import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_27/components/productdetail.dart';
import 'package:pas_mobile_11pplg2_27/components/showcard.dart';
import 'package:pas_mobile_11pplg2_27/controllers/TvshowController.dart';
import 'package:pas_mobile_11pplg2_27/models/tvshowModel.dart';

class ProductListPage extends StatelessWidget {
  ProductListPage({super.key});

  final Tvshowcontroller c = Get.put(Tvshowcontroller());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() {
        if (c.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (c.error.isNotEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.error_outline, size: 48, color: Colors.red),
                const SizedBox(height: 16),
                Text(c.error.value),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () => c.fetchProducts(),
                  child: const Text('Retry'),
                ),
              ],
            ),
          );
        }

        final products = c.products;

        if (products.isEmpty) {
          return const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.tv_off, size: 48, color: Colors.grey),
                SizedBox(height: 16),
                Text('No TV shows available'),
              ],
            ),
          );
        }

        return RefreshIndicator(
          onRefresh: () => c.fetchProducts(),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: GridView.builder(
              itemCount: products.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.65,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
              ),
              itemBuilder: (_, i) {
                final TvshowModel p = products[i];
                return ProductCard(
                  product: p,
                  onDetail: () => showProductDetailDialog(context, p),
                );
              },
            ),
          ),
        );
      }),
    );
  }
}