// lib/models/anime_model.dart

// Model untuk data Anime
class Anime {
  final String title;
  final String posterUrl;
  final String? episodes;
  final String type;
  final List<String>? tags;
  final double? watchProgress;

  Anime({
    required this.title,
    required this.posterUrl,
    this.episodes,
    this.type = "TV",
    this.tags,
    this.watchProgress,
  });

  // Getter yang tampaknya tidak digunakan, tapi kita biarkan saja
  Null get synopsis => null; 
}

// Data Dummy (Mock Data) untuk aplikasi kita
class MockData {

  static final List<Anime> featured = [
    Anime(
      title: "My Hero Academia: Heroes Rising",
      posterUrl: "https://i.redd.it/a5ov8iq14bp31.jpg", // NEW URL
      type: "TV",
      episodes: "CC 6",
      tags: ["Adventure", "School", "Shounen"],
    ),
    Anime(
      title: "Kaiju No. 8",
      posterUrl: "https://static.anikai.to/d3/i/c/50/687bb67f90eb2@300.jpg", // NEW URL
      type: "TV",
      episodes: "CC 12",
      tags: ["Action", "Sci-Fi", "Supernatural"],
    ),
  ];

  static final List<Anime> continueWatching = [
    Anime(
      title: "My Gift Lvl 9999 Unlimited Gacha",
      posterUrl: "https://static.anikai.to/13/i/9/e3/68dfe8c713075@300.jpg", // NEW URL
      type: "TV",
      episodes: "00:30 / 23:52",
      watchProgress: 0.01, // 35%
    ),
    Anime(
      title: "My Status as an Assassin Obviously...",
      posterUrl: "https://upload.wikimedia.org/wikipedia/en/8/86/My_Status_as_an_Assassin_Obviously_Exceeds_the_Hero%27s_LN_vol_1.jpg", // NEW URL
      type: "TV",
      episodes: "00:32 / 23:50",
      watchProgress: 0.01, // 27%
    ),
  ];

  static final List<Anime> latestUpdates = [
    Anime(
      title: "ONE PIECE",
      posterUrl: "https://static.anikai.to/c0/i/2/39/68419c0e23575@300.jpg", // NEW URL
      episodes: "CC 20",
    ),
    Anime(
      title: "Gachiakuta",
      posterUrl: "https://static.anikai.to/8e/i/d/b8/6873ccddc9d2f@300.jpg", // NEW URL
      episodes: "CC 32",
    ),
    Anime(
      title: "Dandadan 2nd Season",
      posterUrl: "https://static.anikai.to/01/i/3/b3/68b9b5fc4f331@300.jpg", // NEW URL
      episodes: "CC 6",
    ),
    Anime(
      title: "Kimetsu no Yaiba: Mugenjou-hen Movie 1 - Akaza Sairai",
      posterUrl: "https://static.anikai.to/02/i/7/b5/681a2d539eb3d@300.jpg", // NEW URL
      episodes: "CC 7",
    ),
    Anime(
      title: "SAKAMOTO DAYS Part 2",
      posterUrl: "https://static.anikai.to/39/i/2/ac/68751ff675f5e@300.jpg", // NEW URL
      episodes: "CC 8",
    ),
    Anime(
      title: "Bungou Stray Dogs 5th Season",
      posterUrl: "https://static.anikai.to/29/i/9/73/6766495d3aa70@300.jpg", // NEW URL
      episodes: "CC 20",
    ),
    Anime(
      title: "Hajime no Ippo: THE FIGHTING!",
      posterUrl: "https://static.anikai.to/27/i/e/43/6766494468b67@300.jpg", // NEW URL
      episodes: "CC 32",
    ),
    Anime(
      title: "Uma Musume: Pretty Derby - Shin Jidai no Tobira",
      posterUrl: "https://static.anikai.to/73/i/8/22/67c275fbb834a@300.jpg", // NEW URL
      episodes: "CC 6",
    ),
    Anime(
      title: "Black Clover",
      posterUrl: "https://static.anikai.to/ce/i/4/56/67664962d6f11@300.jpg", // NEW URL
      episodes: "CC 7",
    ),
    Anime(
      title: "Ore dake Level Up na Ken: Season 2 - Arise from the Shadows",
      posterUrl: "https://static.anikai.to/3c/i/e/d4/67829cc6b52b8@300.jpg", // NEW URL
      episodes: "CC 8",
    ),

  ];

  // PERBAIKAN KRITIS: Menggabungkan semua list anime untuk kebutuhan pencarian
  static List<Anime> get allAnime {
    return [
      ...featured,
      ...continueWatching,
      ...latestUpdates,
    ];
  }
}