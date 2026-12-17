import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import '../models/media_item.dart';
import 'video_player_screen.dart';

class DetailsScreen extends StatelessWidget {
  final MediaItem item;

  const DetailsScreen({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(item.title)),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (item.imageUrl.isNotEmpty)
              CachedNetworkImage(
                imageUrl: item.imageUrl,
                height: 360,
                fit: BoxFit.cover,
                errorWidget: (_, __, ___) => Container(
                  height: 220,
                  color: Colors.grey[900],
                  child: const Icon(Icons.broken_image, size: 64),
                ),
              ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.title,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      if (item.year.isNotEmpty)
                        Chip(label: Text(item.year)),
                      if (item.year.isNotEmpty) const SizedBox(width: 8),
                      if (item.rating.isNotEmpty)
                        Chip(
                          avatar: const Icon(Icons.star, size: 18, color: Colors.amber),
                          label: Text(item.rating),
                        ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      icon: const Icon(Icons.play_arrow),
                      label: const Text('تشغيل الآن'),
                      onPressed: item.videoUrl.isEmpty
                          ? null
                          : () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => VideoPlayerScreen(
                                    title: item.title,
                                    videoUrl: item.videoUrl,
                                  ),
                                ),
                              );
                            },
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    item.description,
                    style: const TextStyle(fontSize: 15, height: 1.5),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
