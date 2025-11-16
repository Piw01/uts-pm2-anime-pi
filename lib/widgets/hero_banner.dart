// lib/widgets/hero_banner.dart

import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:get/get.dart';
import 'package:anime_pi/models/anime_model.dart'; 
import 'package:anime_pi/controllers/home_controller.dart';
import 'package:anime_pi/views/anime_detail_screen.dart'; // Import untuk navigasi Play

// Widget untuk slider "featured anime"
class HeroBanner extends StatelessWidget {
  // Gunakan data featured anime dari MockData
  final List<Anime> items = MockData.featured;
  final HomeController controller = Get.find<HomeController>();
  
  HeroBanner({super.key});

  @override
  Widget build(BuildContext context) {
    // Logika Responsive (seperti yang sudah kamu buat)
    final isWeb = MediaQuery.of(context).size.width > 600;
    final double bannerHeight = isWeb ? 350 : MediaQuery.of(context).size.height * 0.55;
    
    return SizedBox(
      height: bannerHeight, 
      child: CarouselSlider.builder(
        itemCount: items.length,
        itemBuilder: (context, index, realIndex) {
          final anime = items[index];
          return _buildBannerItem(anime, context);
        },
        options: CarouselOptions(
          autoPlay: true,
          viewportFraction: 1.0, 
          height: bannerHeight,
        ),
      ),
    );
  }

  Widget _buildBannerItem(Anime anime, BuildContext context) {
    return Stack(
      children: [
        // Gambar Background
        CachedNetworkImage(
          imageUrl: anime.posterUrl,
          width: double.infinity,
          height: double.infinity,
          fit: BoxFit.cover,
          placeholder: (context, url) => Container(color: Colors.grey[800]),
          errorWidget: (context, url, error) => const Icon(Icons.error),
        ),
        
        // Gradient overlay agar teks terbaca
        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.transparent,
                // ignore: deprecated_member_use
                Colors.black.withOpacity(0.6),
                // ignore: deprecated_member_use
                Colors.black.withOpacity(0.9),
              ],
              stops: const [0.5, 0.8, 1.0],
            ),
          ),
        ),
        
        // Badge Episode
        Positioned(
          top: 16,
          left: 16,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary,
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              anime.episodes ?? "N/A",
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
          ),
        ),

        // Konten Teks dan Tombol
        Positioned(
          bottom: 20,
          left: 16,
          right: 16,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Tags
              Wrap(
                spacing: 8,
                children: anime.tags!
                    .map((tag) => Chip(
                          label: Text(tag, style: const TextStyle(fontSize: 12)),
                          // ignore: deprecated_member_use
                          backgroundColor: Colors.white.withOpacity(0.2),
                          padding: EdgeInsets.zero,
                          labelPadding: const EdgeInsets.symmetric(horizontal: 8),
                        ))
                    .toList(),
              ),
              const SizedBox(height: 8),
              // Judul
              Text(
                anime.title,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  shadows: [Shadow(blurRadius: 4, color: Colors.black54)],
                ),
                maxLines: 2,
              ),
              const SizedBox(height: 16),
              // Tombol Play & Bookmark
              Row(
                children: [
                  // TOMBOL PLAY (Navigasi ke Detail Screen)
                  ElevatedButton.icon(
                    onPressed: () {
                        // Navigasi ke AnimeDetailScreen
                        Get.to(() => const AnimeDetailScreen(), arguments: anime); 
                    },
                    icon: const Icon(Icons.play_arrow, color: Colors.black),
                    label: const Text("Play", style: TextStyle(color: Colors.black)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  
                  // TOMBOL BOOKMARK REAKTIF (Menggunakan Obx)
                  Obx(() {
                    // Cek status favorit dari HomeController
                    final isFavorite = controller.favoriteAnimeIds.contains(anime.title);
                    return OutlinedButton.icon(
                      onPressed: () {
                        controller.toggleFavorite(anime);
                      },
                      icon: Icon(
                        isFavorite ? Icons.bookmark : Icons.bookmark_border, 
                        color: Colors.white
                      ),
                      label: Text(
                        isFavorite ? "Bookmarked" : "Bookmark", 
                        style: const TextStyle(color: Colors.white)
                      ),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.white,
                        side: const BorderSide(color: Colors.white54),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    );
                  }),
                ],
              )
            ],
          ),
        )
      ],
    );
  }
}