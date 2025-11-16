import 'package:anime_pi/widgets/continue_watching_card.dart'; 
import 'package:anime_pi/controllers/home_controller.dart'; 
import 'package:anime_pi/widgets/anime_grid_card.dart'; 
import 'package:anime_pi/widgets/custom_app_bar.dart'; 
import 'package:anime_pi/widgets/hero_banner.dart'; 
import 'package:anime_pi/models/anime_model.dart'; 
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeScreen extends GetView<HomeController> {
  const HomeScreen({super.key});

  // Karena ini GetView, controller seharusnya sudah tersedia, tapi kita panggil Get.put 
  // di awal build untuk memastikan inisialisasi.
  // NOTE: Di GetView, seharusnya cukup menggunakan `controller` tanpa Get.put, 
  // tapi untuk kepastian, kita biarkan `Get.put` di `build` function.

  // Helper untuk menentukan apakah tampilan adalah Desktop/Web
  bool isDesktop(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return width > 600; 
  }

  @override
  Widget build(BuildContext context) {
    // Memastikan Controller terinisialisasi
    final HomeController controller = Get.put(HomeController()); 
    
    // Semua konten scrollable harus berada di dalam CustomScrollView sebagai sliver.
    return Scaffold(
      appBar: const CustomAppBar(),
      drawer: _buildDrawer(), 

      body: CustomScrollView( // <-- PENGGANTIAN UTAMA
        slivers: [
          
          // Debugging Status
          SliverToBoxAdapter(
            child: Obx(() => Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Text("Status: ${controller.searchQuery.value}"),
            )),
          ),
          
          // 1. Hero Banner Widget
          SliverToBoxAdapter(
            child: HeroBanner(),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),

          // 2. Section "Continue Watching" Title
          SliverToBoxAdapter(
            child: _buildSectionTitle("Continue Watching"),
          ),
          
          // 2. Section "Continue Watching" List (ListView horizontal)
          SliverToBoxAdapter(
            child: _buildContinueWatchingList(), // Sudah memiliki SizedBox(height: 220) di dalamnya
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),

          // Info Box
          SliverToBoxAdapter(
            child: _buildInfoBox(),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),

          // 3. Section "Latest Updates" Title
          SliverToBoxAdapter(
            child: _buildSectionTitle("Latest Updates"),
          ),
          
          // 3. Tabs
          SliverToBoxAdapter(
            child: _buildTabs(),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 16)),
          
          // 4. Grid Anime (Responsif & Filtered)
          // Kita harus mengubah GridView.builder menjadi SliverGrid di sini
          Obx(() => _buildLatestUpdatesSliverGrid(context)),
          
          // Jarak bawah sebelum Footer
          const SliverToBoxAdapter(child: SizedBox(height: 40)),
          
          // Footer
          SliverToBoxAdapter(
            child: _buildFooter(), 
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 40)), // Tambahan margin di bawah
        ],
      ),
    );
  }

  // --- WIDGET HELPERS (Diperbarui hanya pada Grid) ---

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
    );
  }

  Widget _buildContinueWatchingList() {
    return SizedBox( 
      height: 220, 
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: MockData.continueWatching.length,
        itemBuilder: (context, index) {
          return ContinueWatchingCard(anime: MockData.continueWatching[index]);
        },
      ),
    );
  }

  Widget _buildInfoBox() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        // ignore: deprecated_member_use
        color: const Color.fromARGB(255, 78, 61, 0).withOpacity(0.3),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color.fromARGB(255, 210, 170, 25)),
      ),
      child: Row(
        children: [
          Icon(Icons.info_outline, color: const Color(0xFFFEA412)),
          const SizedBox(width: 12),
          const Expanded(
            child: Text(
              "Join the 💬 server and bookmark to stay updated!",
              style: TextStyle(fontSize: 13),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabs() {
    return SizedBox(
      height: 40,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: controller.tabs.length,
        itemBuilder: (context, index) {
          final tabName = controller.tabs[index];
          return Obx(() {
            bool isActive = controller.selectedTab.value == tabName;
            return GestureDetector(
              onTap: () => controller.changeTab(tabName),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                margin: const EdgeInsets.only(right: 10),
                decoration: BoxDecoration(
                  color: isActive
                      ? Get.theme.colorScheme.primary
                      : Get.theme.colorScheme.surface,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  tabName,
                  style: TextStyle(
                    color: isActive ? Colors.white : Colors.grey[300],
                    fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
              ),
            );
          });
        },
      ),
    );
  }

  // WIDGET BARU: SLIVER GRID ANIME (Menggantikan _buildLatestUpdatesGrid)
  Widget _buildLatestUpdatesSliverGrid(BuildContext context) {
    // Logika Filter
    final String selectedTab = controller.selectedTab.value;
    final filteredItems = MockData.latestUpdates.where((anime) {
      if (selectedTab == 'All') {
        return true;
      }
      // PENTING: Untuk filtering berdasarkan 'Sub', 'Dub', 'China', 
      // pastikan data 'type' di MockData mencerminkan kategori ini. 
      // Saat ini, semua data type adalah "TV", jadi filter ini tidak akan bekerja.
      // Kita asumsikan 'type' akan diisi dengan kategori yang benar (Sub/Dub/China).
      return anime.type.toLowerCase() == selectedTab.toLowerCase();
    }).toList();

    // Logika Responsive
    final isWeb = isDesktop(context);
    final crossAxisCount = isWeb ? 5 : 2; // 5 kolom di desktop, 2 di mobile
    // Kita gunakan 0.68 agar poster lebih pendek di mobile
    final childAspectRatio = isWeb ? 0.55 : 0.68; 

    return SliverPadding( // <-- Menggantikan Padding biasa
      padding: const EdgeInsets.symmetric(horizontal: 16),
      sliver: SliverGrid( // <-- Sliver Grid
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: crossAxisCount,
          childAspectRatio: childAspectRatio,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
        ),
        delegate: SliverChildBuilderDelegate(
          (context, index) {
            return AnimeGridCard(anime: filteredItems[index]);
          },
          childCount: filteredItems.length,
        ),
      ),
    );
  }

  // WIDGET DRAWER
  Widget _buildDrawer() {
    final drawerItems = [
      'GENRES', 'TYPES', 'NEW RELEASES', 'UPDATES', 'ONGOING', 'RECENT'
    ];

    return Drawer(
      backgroundColor: Colors.grey.shade900,
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(color: Colors.grey.shade900),
            child: const Text(''),
          ),
          
          ...drawerItems.map((item) {
            final isPrimary = item == 'GENRES';
            return ListTile(
              title: Text(
                item,
                style: TextStyle(
                  color: isPrimary ? Get.theme.colorScheme.primary : Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              onTap: () {
                Get.back(); // Tutup Drawer
                Get.snackbar("Navigasi", "Anda mengklik $item", 
                  snackPosition: SnackPosition.BOTTOM, duration: const Duration(seconds: 1));
              },
            );
          }),
        ],
      ),
    );
  }

  // WIDGET FOOTER
  Widget _buildFooter() {
    return Container(
      padding: const EdgeInsets.all(30),
      width: double.infinity,
      color: Colors.grey.shade900, 
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Text(
            "Anime Pi",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          Text(
            "Dibuat dengan Flutter & GetX. | Data Mockup.",
            style: TextStyle(color: Colors.grey[500], fontSize: 12),
          ),
          const SizedBox(height: 20),
          Wrap(
            spacing: 20,
            children: [
              TextButton(onPressed: () {}, child: const Text("Terms", style: TextStyle(color: Colors.white70))),
              TextButton(onPressed: () {}, child: const Text("Privacy", style: TextStyle(color: Colors.white70))),
              TextButton(onPressed: () {}, child: const Text("Contact", style: TextStyle(color: Colors.white70))),
            ],
          )
        ],
      ),
    );
  }
}