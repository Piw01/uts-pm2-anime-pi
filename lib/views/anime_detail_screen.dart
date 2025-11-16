// lib/views/anime_detail_screen.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:anime_pi/models/anime_model.dart';
import 'package:anime_pi/controllers/anime_detail_controller.dart'; 
import 'package:chewie/chewie.dart'; 

class AnimeDetailScreen extends GetView<AnimeDetailController> {
  const AnimeDetailScreen({super.key});

  // Helper untuk menentukan apakah tampilan adalah Desktop/Web (layout 2 kolom)
  bool isDesktop(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return width > 900; 
  }

  @override
  Widget build(BuildContext context) {
    // Ambil data anime dari argumen (pastikan kamu mengirimkan objek Anime saat navigasi)
    final Anime anime = Get.arguments as Anime;
    // Daftarkan controller untuk halaman ini
    Get.put(AnimeDetailController());

    final bool isWebLayout = isDesktop(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(anime.title),
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        elevation: 0,
      ),
      body: Obx(() {
        // Tampilkan loading spinner jika controller sedang memuat video
        if (controller.isLoadingVideo.value || controller.chewieController == null) {
          return const Center(child: CircularProgressIndicator());
        }

        final Widget videoPlayerWidget = AspectRatio(
          aspectRatio: 16 / 9,
          child: Chewie(controller: controller.chewieController!),
        );

        // --- LAYOUT UTAMA ---
        if (isWebLayout) {
          // Layout Desktop/Web (Video + Episode berdampingan)
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 3, 
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      videoPlayerWidget,
                      _buildPlayerControlsAndInfo(anime), 
                    ],
                  ),
                ),
              ),
              Expanded(
                flex: 1, 
                child: _buildEpisodeList(anime, isWebLayout: true), // Kirim isWebLayout
              ),
            ],
          );
        } else {
          // Layout Mobile (Video di atas, Episode di bawah)
          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                videoPlayerWidget,
                _buildPlayerControlsAndInfo(anime), 
                _buildEpisodeList(anime, isWebLayout: false), // Kirim isWebLayout
              ],
            ),
          );
        }
      }),
    );
  }

  // ... (Helper Widgets: _buildPlayerControlsAndInfo, _buildPlayerActionButton, _buildBadge, _buildServerButton) 
  // Biarkan helper ini berada di bawah kode ini, atau masukkan kembali dari jawaban sebelumnya.

  Widget _buildPlayerActionButton(IconData icon, String label) {
    return OutlinedButton.icon(
      onPressed: () {
        Get.snackbar("Aksi", "$label diklik!", 
          snackPosition: SnackPosition.BOTTOM, duration: const Duration(milliseconds: 800));
      },
      style: OutlinedButton.styleFrom(
        foregroundColor: Colors.white,
        side: const BorderSide(color: Colors.white54),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      ),
      icon: Icon(icon, size: 18, color: Colors.white),
      label: Text(label, style: const TextStyle(fontSize: 12)),
    );
  }

  Widget _buildBadge(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        // ignore: deprecated_member_use
        color: color.withOpacity(0.3),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: color),
      ),
      child: Text(text, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
    );
  }
  
  Widget _buildServerButton(String serverName, bool isActive) {
    return ElevatedButton(
      onPressed: () {
        Get.snackbar("Server", "$serverName dipilih!", 
          snackPosition: SnackPosition.BOTTOM, duration: const Duration(milliseconds: 800));
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: isActive ? Get.theme.colorScheme.primary : Colors.grey[800],
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      child: Text(serverName, style: const TextStyle(fontSize: 12)),
    );
  }

  Widget _buildPlayerControlsAndInfo(Anime anime) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _buildPlayerActionButton(Icons.fullscreen, "Focus"),
                _buildPlayerActionButton(Icons.skip_next, "AutoNext"),
                _buildPlayerActionButton(Icons.play_arrow, "AutoPlay"), 
                _buildPlayerActionButton(Icons.fast_forward, "AutoSkip"),
                _buildPlayerActionButton(Icons.skip_previous, "Prev"),
                _buildPlayerActionButton(Icons.skip_next, "Next"),
                _buildPlayerActionButton(Icons.bookmark_border, "Bookmark"), 
                _buildPlayerActionButton(Icons.grid_view, "W20"),
                _buildPlayerActionButton(Icons.report_problem, "Report"),
              ].expand((widget) => [widget, const SizedBox(width: 8)]).toList(),
            ),
          ),
          const SizedBox(height: 20),
          Obx(() => Text(
                "You are watching Episode ${controller.currentEpisodeIndex.value + 1}",
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              )),
          const SizedBox(height: 10),
          Row(
            children: [
              _buildBadge("CC Hard Sub", Colors.orange),
              const SizedBox(width: 8),
              _buildBadge("CC Soft Sub", Colors.blue),
              const SizedBox(width: 8),
              _buildBadge("Dub", Colors.green),
              const Spacer(),
              _buildServerButton("Server 1", true),
              const SizedBox(width: 8),
              _buildServerButton("Server 2", false),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            "If the current server is not working, please try switching to other servers.",
            style: TextStyle(color: Colors.grey[400], fontSize: 12),
          ),
          const SizedBox(height: 30),
          Text(anime.title, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          Text("Type: ${anime.type} | Episodes: ${anime.episodes ?? 'N/A'}", style: const TextStyle(color: Colors.grey)),
          const SizedBox(height: 10),
          Text(anime.synopsis ?? "Deskripsi belum tersedia.", style: const TextStyle(fontSize: 14)),
        ],
      ),
    );
  }

  // WIDGET DAFTAR EPISODE YANG TELAH DIPERBAIKI (Tinggi Terbatas untuk Mobile)
  Widget _buildEpisodeList(Anime anime, {required bool isWebLayout}) {
    // Tentukan tinggi maksimum jika di layout mobile
    // Tinggi 400px cukup untuk mobile agar tidak overflow
    final double mobileHeight = 400; 

    final episodeList = ListView.builder(
      itemCount: controller.episodesData.length,
      itemBuilder: (context, index) {
        final episode = controller.episodesData[index];
        final bool isSelected = controller.currentEpisodeIndex.value == index;
        
        return GestureDetector(
          onTap: () => controller.playEpisode(index),
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
            margin: const EdgeInsets.only(bottom: 8),
            decoration: BoxDecoration(
              // ignore: deprecated_member_use
              color: isSelected ? Get.theme.colorScheme.primary.withOpacity(0.3) : Colors.transparent,
              borderRadius: BorderRadius.circular(8),
              border: isSelected ? Border.all(color: Get.theme.colorScheme.primary) : null,
            ),
            child: Row(
              children: [
                Text("${index + 1}. ", style: const TextStyle(fontWeight: FontWeight.bold)),
                Expanded(
                  child: Text(
                    episode['title'] ?? 'Episode Title',
                    style: TextStyle(
                      color: isSelected ? Colors.white : Colors.grey[300],
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Text(episode['duration'] ?? '', style: TextStyle(color: Colors.grey[500], fontSize: 12)),
              ],
            ),
          ),
        );
      },
    );

    final episodePanel = Container(
      color: Colors.grey.shade900, 
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("Episodes", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              Row(
                children: [
                  IconButton(onPressed: () {}, icon: const Icon(Icons.search, color: Colors.white70)),
                  IconButton(onPressed: () {}, icon: const Icon(Icons.closed_caption, color: Colors.white70)),
                  _buildBadge("CC", Colors.orange),
                ],
              ),
            ],
          ),
          const SizedBox(height: 10),
          // Dropdown Range Episode
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.grey.shade800,
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Row(
              children: [
                Icon(Icons.arrow_left, color: Colors.white),
                Expanded(
                  child: Center(
                    child: Text("001-020", style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                ),
                Icon(Icons.arrow_right, color: Colors.white),
              ],
            ),
          ),
          const SizedBox(height: 16),
          // List Episode
          Expanded(child: episodeList), 
        ],
      ),
    );

    // Jika mode mobile, berikan tinggi tetap agar tidak terjadi overflow (Error: Unbounded Height)
    if (!isWebLayout) {
      return SizedBox(
        height: mobileHeight, 
        child: episodePanel,
      );
    } else {
      // Jika mode desktop, Expanded dari parent Row akan memberikan tinggi yang benar
      return episodePanel;
    }
  }
}