import 'package:flutter/material.dart';
import 'package:pas_mobile_11pplg2_27/models/tvshowModel.dart';

void showProductDetailDialog(BuildContext context, TvshowModel p) {
  // Remove HTML tags from summary
  String cleanSummary = p.summary.replaceAll(RegExp(r'<[^>]*>'), '');

  showDialog(
    context: context,
    builder: (_) => AlertDialog(
      title: Text(p.name),
      content: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            // Image
            if (p.image != null)
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  p.image!.original,
                  height: 200,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      height: 200,
                      color: Colors.grey[300],
                      child: const Icon(Icons.tv, size: 50),
                    );
                  },
                ),
              ),
            const SizedBox(height: 12),

            // Genres
            if (p.genres.isNotEmpty) ...[
              const Text(
                'Genres:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              Wrap(
                spacing: 4,
                children: p.genres
                    .map((genre) => Chip(
                          label: Text(genre),
                          labelStyle: const TextStyle(fontSize: 12),
                          padding: EdgeInsets.zero,
                          materialTapTargetSize:
                              MaterialTapTargetSize.shrinkWrap,
                        ))
                    .toList(),
              ),
              const SizedBox(height: 12),
            ],

            // Rating
            Row(
              children: [
                const Text(
                  'Rating: ',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const Icon(Icons.star, color: Colors.amber, size: 20),
                const SizedBox(width: 4),
                Text(p.rating.average?.toString() ?? 'N/A'),
              ],
            ),
            const SizedBox(height: 8),

            // Status
            Row(
              children: [
                const Text(
                  'Status: ',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(p.status),
              ],
            ),
            const SizedBox(height: 8),

            // Language
            Row(
              children: [
                const Text(
                  'Language: ',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(p.language),
              ],
            ),
            const SizedBox(height: 8),

            // Runtime
            if (p.runtime != null) ...[
              Row(
                children: [
                  const Text(
                    'Runtime: ',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Text('${p.runtime} minutes'),
                ],
              ),
              const SizedBox(height: 8),
            ],

            // Premiered
            if (p.premiered != null) ...[
              Row(
                children: [
                  const Text(
                    'Premiered: ',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Text('${p.premiered!.day}/${p.premiered!.month}/${p.premiered!.year}'),
                ],
              ),
              const SizedBox(height: 8),
            ],

            // Network
            if (p.network != null) ...[
              Row(
                children: [
                  const Text(
                    'Network: ',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Expanded(child: Text(p.network!.name)),
                ],
              ),
              const SizedBox(height: 8),
            ],

            // Schedule
            if (p.schedule.days.isNotEmpty) ...[
              const Text(
                'Schedule:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              Text('${p.schedule.days.join(", ")} at ${p.schedule.time}'),
              const SizedBox(height: 12),
            ],

            // Summary
            if (cleanSummary.isNotEmpty) ...[
              const Text(
                'Summary:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              Text(
                cleanSummary,
                textAlign: TextAlign.justify,
              ),
            ],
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