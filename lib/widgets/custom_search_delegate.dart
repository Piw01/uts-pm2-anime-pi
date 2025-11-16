import 'package:anime_pi/controllers/home_controller.dart';
import 'package:anime_pi/widgets/anime_grid_card.dart'; 
import 'package:anime_pi/models/anime_model.dart'; 
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:async'; // Diperlukan untuk Future.microtask

class CustomAnimeSearchDelegate extends SearchDelegate<Anime?> {
  final HomeController controller = Get.find<HomeController>();

  // HELPER: Menentukan apakah tampilan adalah Desktop/Web (breakpoint > 600)
  bool _isDesktop(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return width > 600; 
  }
  
  @override
  ThemeData appBarTheme(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return theme.copyWith(
      appBarTheme: AppBarTheme(
        backgroundColor: theme.scaffoldBackgroundColor,
        elevation: 0,
        iconTheme: theme.iconTheme.copyWith(color: Colors.white),
        toolbarTextStyle: theme.textTheme.bodyMedium, 
        titleTextStyle: theme.textTheme.titleLarge,
      ),
      inputDecorationTheme: InputDecorationTheme(
        hintStyle: TextStyle(color: Colors.grey[600]),
        border: InputBorder.none,
      ),
    );
  }

  // Aksi di kanan search bar (tombol clear)
  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      IconButton(
        icon: const Icon(Icons.clear),
        onPressed: () {
          query = ''; 
          controller.updateSearchQuery(''); 
          showSuggestions(context); 
        },
      ),
    ];
  }

  // Aksi di kiri search bar (tombol back)
  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      icon: AnimatedIcon(
        icon: AnimatedIcons.menu_arrow,
        progress: transitionAnimation,
      ),
      onPressed: () {
        controller.updateSearchQuery('');
        close(context, null);
      },
    );
  }

  // Hasil Pencarian (Setelah user menekan enter/klik salah satu saran)
  @override
  Widget buildResults(BuildContext context) {
    // FIX STATE: Menunda pembaruan state menggunakan Future.microtask
    Future.microtask(() {
      controller.updateSearchQuery(query);
    });
    
    // LOGIKA RESPONSIVE
    final isWeb = _isDesktop(context);
    // Di mobile: 2 kolom | Di desktop: 5 kolom
    final crossAxisCount = isWeb ? 5 : 2; 
    // Di mobile: 0.68 | Di desktop: 0.55
    final childAspectRatio = isWeb ? 0.55 : 0.68; 
    
    return Obx(() {
      final results = controller.searchResults;

      if (results.isEmpty) {
        return Center(
          child: Text("Tidak ada hasil untuk '$query'", style: const TextStyle(color: Colors.grey)),
        );
      }
      
      return GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: crossAxisCount, // Variabel dinamis
          childAspectRatio: childAspectRatio, // Variabel dinamis
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
        ),
        itemCount: results.length,
        itemBuilder: (context, index) {
          final anime = results[index];
          return AnimeGridCard(anime: anime); 
        },
      );
    });
  }

  // Saran Pencarian (Saat user mulai mengetik)
  @override
  Widget buildSuggestions(BuildContext context) {
    // FIX STATE: Menunda pembaruan state menggunakan Future.microtask
    Future.microtask(() {
      controller.updateSearchQuery(query); 
    });

    return Obx(() {
      final suggestions = controller.searchResults;

      if (suggestions.isEmpty && query.isNotEmpty) {
        return Center(
          child: Text("Tidak ada saran untuk '$query'", style: const TextStyle(color: Colors.grey)),
        );
      }
      
      // Gunakan ListView untuk menampilkan saran secara vertikal
      return ListView.builder(
        itemCount: suggestions.length,
        itemBuilder: (context, index) {
          final anime = suggestions[index];
          return ListTile(
            leading: const Icon(Icons.search),
            title: Text(anime.title, style: const TextStyle(color: Colors.white)),
            onTap: () {
              query = anime.title; 
              showResults(context);
            },
          );
        },
      );
    });
  }
}