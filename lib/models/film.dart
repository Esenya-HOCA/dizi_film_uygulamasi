class Film {
  final int id;
  final String baslik;
  final String tur;
  final int yil;
  final double puan;
  final String aciklama;
  final String yonetmen;
  final List<String> oyuncular;
  final String sure; // "2s 28dk" formatında
  final String gorselUrl;
  final bool diziMi;
  bool favorilereEklendi;

  Film({
    required this.id,
    required this.baslik,
    required this.tur,
    required this.yil,
    required this.puan,
    required this.aciklama,
    required this.yonetmen,
    required this.oyuncular,
    required this.sure,
    required this.gorselUrl,
    required this.diziMi,
    this.favorilereEklendi = false,
  });

  factory Film.fromJson(Map<String, dynamic> json) {
    return Film(
      id: json['id'],
      baslik: json['baslik'],
      tur: json['tur'],
      yil: json['yil'],
      puan: (json['puan'] as num).toDouble(),
      aciklama: json['aciklama'],
      yonetmen: json['yonetmen'],
      oyuncular: List<String>.from(json['oyuncular']),
      sure: json['sure'],
      gorselUrl: json['gorselUrl'],
      diziMi: json['diziMi'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'baslik': baslik,
      'tur': tur,
      'yil': yil,
      'puan': puan,
      'aciklama': aciklama,
      'yonetmen': yonetmen,
      'oyuncular': oyuncular,
      'sure': sure,
      'gorselUrl': gorselUrl,
      'diziMi': diziMi,
    };
  }
}
