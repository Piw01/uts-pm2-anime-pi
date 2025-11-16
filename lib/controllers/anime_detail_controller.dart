// lib/controllers/anime_detail_controller.dart
import 'package:get/get.dart';
import 'package:video_player/video_player.dart';
import 'package:chewie/chewie.dart'; // Jika kamu pakai Chewie

class AnimeDetailController extends GetxController {
  late VideoPlayerController videoPlayerController;
  ChewieController? chewieController; // Jika kamu pakai Chewie
  final currentEpisodeIndex = 0.obs; // Episode yang sedang diputar (index)
  final isPlaying = false.obs;
  final isLoadingVideo = true.obs;

  // URL Video Dummy (ganti dengan URL video yang valid)
  final List<String> episodeVideoUrls = [
    'https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4',
    // Tambahkan URL video lain untuk episode 2, 3, dst.
    'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4',
    'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerBlazes.mp4',
  ];

  // Episode data (gunakan MockData atau ambil dari Anime model)
  final RxList<Map<String, String>> episodesData = <Map<String, String>>[
    {'title': 'The Last One', 'duration': '25:00'},
    {'title': 'A Rambunctious Girl', 'duration': '24:30'},
    {'title': 'A Small Evolution', 'duration': '23:50'},
    {'title': 'A Large Vessel', 'duration': '25:10'},
    {'title': 'Those Who Follow', 'duration': '24:00'},
    {'title': 'Our Goals', 'duration': '23:45'},
    // ... tambahkan lebih banyak episode
  ].obs;


  @override
  void onInit() {
    super.onInit();
    _initializePlayer(currentEpisodeIndex.value);
  }

  Future<void> _initializePlayer(int index) async {
    isLoadingVideo.value = true;
    if (index >= 0 && index < episodeVideoUrls.length) {
      videoPlayerController = VideoPlayerController.networkUrl(Uri.parse(episodeVideoUrls[index]));
      await videoPlayerController.initialize();
      
      // Jika menggunakan Chewie
      chewieController = ChewieController(
        videoPlayerController: videoPlayerController,
        autoPlay: true,
        looping: false,
        aspectRatio: 16 / 9,
        // Contoh untuk custom controls (Chewie menyediakan banyak kustomisasi)
        // customControls: YourCustomControlsWidget(), 
      );

      videoPlayerController.addListener(_videoListener);
      videoPlayerController.play();
      isPlaying.value = true;
    } else {
      Get.snackbar("Error", "Episode tidak ditemukan!");
    }
    isLoadingVideo.value = false;
  }

  void _videoListener() {
    // Bisa digunakan untuk update progress bar custom
    // print('Current position: ${videoPlayerController.value.position}');
  }

  void playEpisode(int index) {
    if (index == currentEpisodeIndex.value) return; // Jangan putar ulang episode yang sama

    currentEpisodeIndex.value = index;
    videoPlayerController.removeListener(_videoListener); // Hapus listener lama
    chewieController?.dispose(); // Buang controller chewie lama
    videoPlayerController.dispose(); // Buang controller video lama
    _initializePlayer(index);
  }

  void togglePlayPause() {
    if (videoPlayerController.value.isPlaying) {
      videoPlayerController.pause();
      isPlaying.value = false;
    } else {
      videoPlayerController.play();
      isPlaying.value = true;
    }
  }

  @override
  void onClose() {
    videoPlayerController.removeListener(_videoListener);
    videoPlayerController.dispose();
    chewieController?.dispose();
    super.onClose();
  }
}