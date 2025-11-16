import 'package:anime_pi/controllers/home_controller.dart';
import 'package:anime_pi/views/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Anime Pi',
      theme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: const Color.fromARGB(255, 243, 173, 33), // Warna merah yang kamu gunakan
        scaffoldBackgroundColor: const Color(0xFF1A1A1A), // Background gelap
        colorScheme: const ColorScheme.dark( // Mendefinisikan colorScheme
          primary: Color.fromARGB(255, 243, 173, 33),
          secondary: Color.fromARGB(255, 243, 173, 33), // Atau warna aksen lain
          surface: Color(0xFF2C2C2C), // Untuk background tab/card
        ),
        textTheme: const TextTheme(
          bodyLarge: TextStyle(color: Colors.white),
          bodyMedium: TextStyle(color: Colors.white70),
          // Tambahkan styling teks lainnya jika diperlukan
        ),
        useMaterial3: true,
      ),
      initialBinding: BindingsBuilder(() {
        Get.lazyPut(() => HomeController());
        // Tidak perlu AnimeDetailController di sini karena akan diinisialisasi di halaman detailnya
      }),
      home: HomeScreen(),
      // Jika kamu menggunakan GetX Router:
      // initialRoute: AppPages.INITIAL,
      // getPages: AppPages.routes,
    );
  }
}

class HomeBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HomeController>(() => HomeController());
  }
}