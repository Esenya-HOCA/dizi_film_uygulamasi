import '../models/film.dart';

class FilmVerisi {
  static final List<Map<String, dynamic>> _jsonVerisi = [
    {
      'id': 1,
      'baslik': 'Inception',
      'tur': 'Bilim Kurgu',
      'yil': 2010,
      'puan': 8.8,
      'aciklama':
          'Dom Cobb, rüyalar içinde gizli bilgileri çalan yetenekli bir hırsızdır. Geçmişini silme karşılığında imkânsız bir görevi üstlenir: Birine fikir yerleştirmek.',
      'yonetmen': 'Christopher Nolan',
      'oyuncular': ['Leonardo DiCaprio', 'Joseph Gordon-Levitt', 'Elliot Page'],
      'sure': '2s 28dk',
      'gorselUrl':
          'https://image.tmdb.org/t/p/w500/9gk7adHYeDvHkCSEqAvQNLV5Uge.jpg',
      'diziMi': false,
    },
    {
      'id': 2,
      'baslik': 'Breaking Bad',
      'tur': 'Dram / Suç',
      'yil': 2008,
      'puan': 9.5,
      'aciklama':
          'Kanser teşhisi alan kimya öğretmeni Walter White, ailesine para bırakmak için eski öğrencisiyle uyuşturucu imparatorluğu kurar.',
      'yonetmen': 'Vince Gilligan',
      'oyuncular': ['Bryan Cranston', 'Aaron Paul', 'Anna Gunn'],
      'sure': '5 Sezon',
      'gorselUrl':
          'https://image.tmdb.org/t/p/w500/ggFHVNu6YYI5L9pCfOacjizRGt.jpg',
      'diziMi': true,
    },
    {
      'id': 3,
      'baslik': 'Interstellar',
      'tur': 'Bilim Kurgu',
      'yil': 2014,
      'puan': 8.6,
      'aciklama':
          'İnsanlığın geleceği tehlikede. Bir grup kaşif, kara delikler aracılığıyla insanlığı kurtarabilecek yeni bir gezegen arayışına çıkar.',
      'yonetmen': 'Christopher Nolan',
      'oyuncular': ['Matthew McConaughey', 'Anne Hathaway', 'Jessica Chastain'],
      'sure': '2s 49dk',
      'gorselUrl':
          'https://image.tmdb.org/t/p/w500/gEU2QniE6E77NI6lCU6MxlNBvIx.jpg',
      'diziMi': false,
    },
    {
      'id': 4,
      'baslik': 'The Bear',
      'tur': 'Komedi / Dram',
      'yil': 2022,
      'puan': 8.7,
      'aciklama':
          'Ünlü bir şef, ailesinin Chicago restoranını devraldıktan sonra kaotik mutfağı düzene sokmaya çalışır.',
      'yonetmen': 'Christopher Storer',
      'oyuncular': ['Jeremy Allen White', 'Ebon Moss-Bachrach', 'Ayo Edebiri'],
      'sure': '3 Sezon',
      'gorselUrl':
          'https://image.tmdb.org/t/p/w500/sHFlbKS3WLqMnp9t2ghADIJFnuQ.jpg',
      'diziMi': true,
    },
    {
      'id': 5,
      'baslik': 'The Dark Knight',
      'tur': 'Aksiyon / Suç',
      'yil': 2008,
      'puan': 9.0,
      'aciklama':
          'Batman, Gotham\'ı Joker\'ın kaosundan korumak için ahlaki sınırlarını test eden bir savaşa girer.',
      'yonetmen': 'Christopher Nolan',
      'oyuncular': ['Christian Bale', 'Heath Ledger', 'Aaron Eckhart'],
      'sure': '2s 32dk',
      'gorselUrl':
          'https://image.tmdb.org/t/p/w500/qJ2tW6WMUDux911r6m7haRef0WH.jpg',
      'diziMi': false,
    },
    {
      'id': 6,
      'baslik': 'Stranger Things',
      'tur': 'Bilim Kurgu / Korku',
      'yil': 2016,
      'puan': 8.7,
      'aciklama':
          'Küçük bir kasabada bir çocuğun kaybolmasıyla başlayan gizemli olaylar, doğaüstü güçlerin varlığını gün yüzüne çıkarır.',
      'yonetmen': 'Duffer Brothers',
      'oyuncular': ['Millie Bobby Brown', 'Finn Wolfhard', 'Winona Ryder'],
      'sure': '4 Sezon',
      'gorselUrl':
          'https://image.tmdb.org/t/p/w500/49WJfeN0moxb9IPfGn8AIqMGskD.jpg',
      'diziMi': true,
    },
    {
      'id': 7,
      'baslik': 'Parasite',
      'tur': 'Dram / Gerilim',
      'yil': 2019,
      'puan': 8.5,
      'aciklama':
          'Yoksul bir aile, varlıklı bir ailenin evine sızdıkça sınıf çatışması kaçınılmaz bir hal alır.',
      'yonetmen': 'Bong Joon-ho',
      'oyuncular': ['Song Kang-ho', 'Lee Sun-kyun', 'Cho Yeo-jeong'],
      'sure': '2s 12dk',
      'gorselUrl':
          'https://image.tmdb.org/t/p/w500/7IiTTgloJzvGI1TAYymCfbfl3vT.jpg',
      'diziMi': false,
    },
    {
      'id': 8,
      'baslik': 'Chernobyl',
      'tur': 'Tarih / Dram',
      'yil': 2019,
      'puan': 9.4,
      'aciklama':
          'Nükleer felaket sonrası gizlenen gerçekleri ve kahraman insanların mücadelesini belgeleyen, ödüllü mini dizi.',
      'yonetmen': 'Johan Renck',
      'oyuncular': ['Jared Harris', 'Stellan Skarsgård', 'Emily Watson'],
      'sure': '1 Sezon',
      'gorselUrl':
          'https://image.tmdb.org/t/p/w500/hlLXt2tOPT6RRnjiUmoxyG1LTFi.jpg',
      'diziMi': true,
    },
    {
      'id': 9,
      'baslik': 'Oppenheimer',
      'tur': 'Biyografi / Dram',
      'yil': 2023,
      'puan': 8.3,
      'aciklama':
          'Atom bombasını geliştiren J. Robert Oppenheimer\'ın hayatını ve nükleer çağın başlangıcındaki ahlaki ikilemi anlatan epik yapım.',
      'yonetmen': 'Christopher Nolan',
      'oyuncular': ['Cillian Murphy', 'Emily Blunt', 'Robert Downey Jr.'],
      'sure': '3s 00dk',
      'gorselUrl':
          'https://image.tmdb.org/t/p/w500/8Gxv8gSFCU0XGDykEGv7zR1n2ua.jpg',
      'diziMi': false,
    },
  ];

  static List<Film> tumFilmleriGetir() {
    return _jsonVerisi.map((json) => Film.fromJson(json)).toList();
  }

  static List<Film> sadeceFilimleriGetir() {
    return tumFilmleriGetir().where((f) => !f.diziMi).toList();
  }

  static List<Film> sadeceDizileriGetir() {
    return tumFilmleriGetir().where((f) => f.diziMi).toList();
  }

  static List<Film> tureGoreFiltrele(String tur) {
    return tumFilmleriGetir()
        .where((f) => f.tur.toLowerCase().contains(tur.toLowerCase()))
        .toList();
  }

  static List<Film> ara(String kelime) {
    return tumFilmleriGetir()
        .where((f) => f.baslik.toLowerCase().contains(kelime.toLowerCase()))
        .toList();
  }
}
