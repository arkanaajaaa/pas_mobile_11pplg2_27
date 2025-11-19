import 'package:flutter/material.dart';
import 'package:pas_mobile_11pplg2_27/models/tvshowModel.dart';
import 'package:pas_mobile_11pplg2_27/models/tvshowModel.dart';


void showProductDetailDialog(BuildContext context, TvshowModel p) {
  showDialog(
    context: context,
    builder: (_) => AlertDialog(
      title: Text(p.name),
      content: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image.network(p.image, height: 150),
            const SizedBox(height: 8),
            Text(p.genres.join(', ')),
            const SizedBox(height: 8),
           
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text("Close"),
        ),
      ],
    ),
  );
}
