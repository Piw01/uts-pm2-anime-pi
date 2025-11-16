import 'package:get/get.dart';
import 'package:anime_pi/models/anime_model.dart'; 

class HomeController extends GetxController {
  
  // Deklarasi Variabel Reaktif
  final selectedTab = 'All'.obs;
  final tabs = ['All', 'Sub', 'Dub', 'China'];

  // RxList diinisialisasi langsung dengan list kosong
  final RxList<Anime> allAnimeList = <Anime>[].obs; 
  
  final RxString searchQuery = ''.obs;
  final RxList<Anime> searchResults = <Anime>[].obs; 

  final favoriteAnimeIds = <String>{}.obs; 

  @override
  void onInit() {
    super.onInit();
    
    // --- INISIALISASI ---

    // 1. Isi data dari MockData.allAnime ke allAnimeList
    // (Menggunakan ?? [] untuk memastikan list tidak null)
    allAnimeList.assignAll(MockData.allAnime); 
    
    // 2. Isi searchResults dengan semua data dari allAnimeList
    searchResults.assignAll(allAnimeList); 
    
    // 3. PENGGUNAAN DEBOUNCE: Mencegah filter berjalan pada setiap ketikan 
    // dan mengatasi build phase error.
    debounce(
      searchQuery, 
      (_) => _filterAnime(), // Panggil filter
      time: const Duration(milliseconds: 300), // Tunggu 300ms setelah user berhenti mengetik
    ); 
  }

  void _filterAnime() {
    final query = searchQuery.value.toLowerCase().trim();

    if (query.isEmpty) {
      searchResults.assignAll(allAnimeList);
      return;
    }
    
    // Logika Filter: Mencari judul yang mengandung query (case-insensitive)
    final filteredList = allAnimeList.where((anime) {
      return anime.title.toLowerCase().contains(query);
    }).toList();

    searchResults.assignAll(filteredList);
  }

  void updateSearchQuery(String query) {
    searchQuery.value = query;
  }

  void changeTab(String tabName) {
    selectedTab.value = tabName;
  }

  void toggleFavorite(Anime anime) {
    if (favoriteAnimeIds.contains(anime.title)) {
      favoriteAnimeIds.remove(anime.title);
      Get.snackbar("Unfavorited", "${anime.title} dihapus dari daftar favorit.", 
        snackPosition: SnackPosition.BOTTOM, duration: const Duration(seconds: 2));
    } else {
      favoriteAnimeIds.add(anime.title);
      Get.snackbar("Favorited", "${anime.title} ditambahkan ke favorit!", 
        snackPosition: SnackPosition.BOTTOM, duration: const Duration(seconds: 2));
    }
  }
}