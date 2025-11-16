import 'package:anime_pi/widgets/custom_search_delegate.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      // ignore: deprecated_member_use
      backgroundColor: Theme.of(context).scaffoldBackgroundColor.withOpacity(0.9),
      elevation: 0,
      
      // Ikon Menu (Garis 3) untuk membuka Drawer
      leading: Builder( 
        builder: (context) => IconButton(
          icon: const Icon(Icons.menu),
          onPressed: () {
            Scaffold.of(context).openDrawer(); // Membuka Drawer
          },
        ),
      ),

      title: Text(
        "Anime Pi",
        style: TextStyle(
          color: Theme.of(context).colorScheme.primary, 
          fontWeight: FontWeight.bold, 
          fontSize: 20
        ),
      ),
      centerTitle: false,
      
      actions: [
        IconButton(
          icon: const Icon(Icons.notifications_none),
          onPressed: () {
            Get.snackbar("Aksi", "Tombol Notifikasi diklik");
          },
        ),
        
        IconButton(
          icon: const Icon(Icons.search),
          onPressed: () {
            // Panggil fitur pencarian di sini
            showSearch(
              context: context,
              delegate: CustomAnimeSearchDelegate(), // Gunakan delegate yang baru kamu buat
            );
          },
        ),

        // PopupMenuButton untuk Akun (Sesuai Gambar 3)
        PopupMenuButton<String>(
          onSelected: (value) {
            Get.snackbar("Profile Action", "Anda memilih $value", 
              snackPosition: SnackPosition.BOTTOM, duration: const Duration(seconds: 1));
          },
          itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
            // Header Akun
            const PopupMenuItem<String>(
              enabled: false,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Pi01", style: TextStyle(fontWeight: FontWeight.bold)),
                  Text("Pi01", style: TextStyle(fontSize: 12, color: Colors.grey)),
                ],
              ),
            ),
            const PopupMenuDivider(),
            
            // Item-item Menu Akun
            _buildPopupItem(context, 'Profile Page', Icons.description, 'profile'),
            _buildPopupItem(context, 'Edit Profile', Icons.person, 'edit'),
            _buildPopupItem(context, 'Continue Watching', Icons.history, 'continue'),
            _buildPopupItem(context, 'Bookmarks', Icons.favorite_border, 'bookmarks'),
            _buildPopupItem(context, 'Notifications', Icons.notifications_none, 'notifications'),
            _buildPopupItem(context, 'Import/Export', Icons.import_export, 'import'),
            _buildPopupItem(context, 'Settings', Icons.settings, 'settings'),
          ],
          icon: const Icon(Icons.person), 
        ),
        const SizedBox(width: 8),
      ],
    );
  }

  // Helper method untuk item di popup menu
  PopupMenuEntry<String> _buildPopupItem(BuildContext context, String title, IconData icon, String value) {
    return PopupMenuItem<String>(
      value: value,
      child: Row(
        children: [
          Icon(icon, size: 20, color: Colors.white),
          const SizedBox(width: 12),
          Text(title),
        ],
      ),
    );
  }



  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}