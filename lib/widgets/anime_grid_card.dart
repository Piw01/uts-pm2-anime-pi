// lib/widgets/anime_grid_card.dart

import 'package:flutter/material.dart';
import 'package:anime_pi/models/anime_model.dart';
import 'package:cached_network_image/cached_network_image.dart'; 
import 'package:get/get.dart'; // <-- TAMBAH: Import GetX untuk navigasi
import 'package:anime_pi/views/anime_detail_screen.dart'; // <-- TAMBAH: Import Halaman Detail

// Card untuk item di "Latest Updates" Grid
class AnimeGridCard extends StatelessWidget {
  final Anime anime;
  const AnimeGridCard({super.key, required this.anime});

  @override
  Widget build(BuildContext context) {
    // Tema warna utama (misalnya merah)
    final primaryColor = Theme.of(context).colorScheme.primary; 

    // 1. Bungkus Card dengan InkWell
    return InkWell(
      onTap: () {
        // Logika Navigasi: Pindah ke halaman detail dan kirim data anime
        Get.to(() => const AnimeDetailScreen(), arguments: anime);
      },
      borderRadius: BorderRadius.circular(10), // Memberi efek ripple yang bagus saat diklik
      child: Card(
        color: Colors.transparent, 
        elevation: 0,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ----------------------------------------------------
            // BAGIAN GAMBAR (Stack)
            // ----------------------------------------------------
            Expanded( // Bungkus Stack dengan Expanded agar mengisi ruang vertikal
              child: Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: AspectRatio(
                      aspectRatio: 2 / 3, // Rasio standar poster
                      child: CachedNetworkImage( 
                        imageUrl: anime.posterUrl, // <-- Pakai imageUrl:
                        fit: BoxFit.cover,
                        placeholder: (context, url) => Container(color: Colors.grey.shade900),
                        errorWidget: (context, url, error) => Container( // Ganti errorBuilder ke errorWidget
                            color: Colors.red[900], child: const Center(child: Icon(Icons.error, color: Colors.white, size: 40))),
                      ),
                    ),
                  ),
                  
                  // Badge 'NEW'
                  Positioned(
                    top: 8,
                    left: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: primaryColor, // Warna merah
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: const Text(
                        'NEW',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  // Badge Episode dan Tipe di bagian bawah
                  Positioned(
                    bottom: 8,
                    left: 8,
                    right: 8,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Badge Episode
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            // ignore: deprecated_member_use
                            color: Colors.black.withOpacity(0.7),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            anime.episodes ?? "CC N/A",
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        
                        // Badge Tipe
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            // ignore: deprecated_member_use
                            color: Colors.black.withOpacity(0.7),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            anime.type,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            // ----------------------------------------------------
            // END BAGIAN GAMBAR
            // ----------------------------------------------------

            const SizedBox(height: 8),
            
            // Judul Anime
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4.0),
              child: Text(
                anime.title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
                maxLines: 2, 
                overflow: TextOverflow.ellipsis,  
              ),
            ),
          ],
        ),
      ),
    );
  }
}