// lib/widgets/continue_watching_card.dart

import 'package:flutter/material.dart';
import 'package:anime_pi/models/anime_model.dart';
import 'package:cached_network_image/cached_network_image.dart'; 
import 'package:get/get.dart'; // <-- IMPORT GETX UNTUK NAVIGASI
import 'package:anime_pi/views/anime_detail_screen.dart'; // <-- IMPORT DETAIL SCREEN

// Card untuk item di "Continue Watching"
class ContinueWatchingCard extends StatelessWidget {
  final Anime anime;
  const ContinueWatchingCard({super.key, required this.anime});

  @override
  Widget build(BuildContext context) {
    // 1. Ganti Container utama menjadi InkWell
    return InkWell(
      onTap: () {
        // Navigasi ke AnimeDetailScreen dan kirim data anime
        Get.to(() => const AnimeDetailScreen(), arguments: anime);
      },
      borderRadius: BorderRadius.circular(10),
      child: Container(
        // Kita batasi tinggi Container utama karena item ini ada di ListView horizontal
        width: 160,
        // Hapus margin di sini, pindahkan ke ListView.builder di home_screen.dart
        margin: const EdgeInsets.only(right: 12), 
        
        // Atur tinggi keseluruhan Column agar ListView horizontal tidak bingung
        // Tinggi 220px sudah didefinisikan di home_screen, jadi kita gunakan batasan fleksibel
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          // 2. Gunakan MainAxisSize.min agar Column menyesuaikan tingginya 
          // dengan kontennya di dalam ListView horizontal
          mainAxisSize: MainAxisSize.min, 
          children: [
            // ----------------------------------------------------
            // BAGIAN GAMBAR (Stack)
            // ----------------------------------------------------
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: AspectRatio(
                    // Rasio dibuat sedikit lebih rendah agar card lebih pendek
                    aspectRatio: 16 / 10, 
                    child: CachedNetworkImage( 
                      imageUrl: anime.posterUrl, 
                      fit: BoxFit.cover,
                      placeholder: (context, url) => Container(color: Colors.grey.shade900),
                      errorWidget: (context, url, error) => Container(
                          color: Colors.red[900], child: const Center(child: Icon(Icons.error, color: Colors.white))),
                    ),
                  ),
                ),
                // Play Button Overlay (di tengah gambar)
                const Positioned.fill(
                  child: Center(
                    child: Icon(
                      Icons.play_circle_fill,
                      color: Colors.white,
                      size: 40,
                    ),
                  ),
                ),
                // Progress Bar di bagian bawah gambar
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: LinearProgressIndicator(
                    value: anime.watchProgress ?? 0.0,
                    // ignore: deprecated_member_use
                    backgroundColor: Colors.black.withOpacity(0.5),
                    valueColor: const AlwaysStoppedAnimation<Color>(Colors.red),
                  ),
                ),
              ],
            ),
            // ----------------------------------------------------
            // END BAGIAN GAMBAR
            // ----------------------------------------------------

            const SizedBox(height: 8),
            
            // Judul Anime 
            // 3. Hapus Expanded, kita berikan batasan maxLines saja
            Text(
              anime.title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            
            const SizedBox(height: 4),
            
            // Informasi Episode/Waktu Tonton
            Text(
              anime.episodes ?? "",
              style: TextStyle(
                color: Colors.grey[400],
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }
}