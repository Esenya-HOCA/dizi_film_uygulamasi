import 'package:flutter/material.dart';
import '../models/film.dart';
import '../theme/app_tema.dart';
import '../widgets/puan_yildizlari.dart';

class DetaySayfasi extends StatefulWidget {
  final Film film;
  final Function(Film) favoriyeEkle;
  final Function(Film) favoridanCikar;

  const DetaySayfasi({
    super.key,
    required this.film,
    required this.favoriyeEkle,
    required this.favoridanCikar,
  });

  @override
  State<DetaySayfasi> createState() => _DetaySayfasiState();
}

class _DetaySayfasiState extends State<DetaySayfasi> {
  bool _favoride = false;

  @override
  Widget build(BuildContext context) {
    final film = widget.film;

    return Scaffold(
      backgroundColor: AppTema.arkaplan,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 380,
            pinned: true,
            backgroundColor: AppTema.birincil,
            leading: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(
                margin: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.4),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.arrow_back_rounded,
                  color: Colors.white,
                  size: 20,
                ),
              ),
            ),
            actions: [
              GestureDetector(
                onTap: () => setState(() => _favoride = !_favoride),
                child: Container(
                  margin: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.4),
                    shape: BoxShape.circle,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8),
                    child: Icon(
                      _favoride
                          ? Icons.bookmark_rounded
                          : Icons.bookmark_border_rounded,
                      color: _favoride ? AppTema.vurgu : Colors.white,
                      size: 20,
                    ),
                  ),
                ),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                    film.gorselUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      color: AppTema.birincil,
                      child: const Center(
                        child: Icon(
                          Icons.movie_outlined,
                          size: 80,
                          color: Colors.white30,
                        ),
                      ),
                    ),
                  ),
                  // Gradient overlay
                  DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withOpacity(0.85),
                        ],
                        stops: const [0.5, 1.0],
                      ),
                    ),
                  ),

                  Positioned(
                    bottom: 20,
                    left: 20,
                    right: 20,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: film.diziMi
                                ? AppTema.vurgu
                                : AppTema.birincil,
                            borderRadius: BorderRadius.circular(6),
                            border: Border.all(
                              color: Colors.white.withOpacity(0.3),
                            ),
                          ),
                          child: Text(
                            film.diziMi ? 'DİZİ' : 'FİLM',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 1,
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),

                        Text(
                          film.baslik,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 26,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.5,
                          ),
                        ),
                        const SizedBox(height: 6),

                        Row(
                          children: [
                            PuanYildizlari(puan: film.puan),
                            const SizedBox(width: 8),
                            Text(
                              '${film.puan}/10',
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: AppTema.yuzeY,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppTema.ayirici),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _bilgiKolonu(
                          Icons.calendar_today_rounded,
                          '${film.yil}',
                          'Yıl',
                        ),
                        _dikey_cizgi(),
                        _bilgiKolonu(
                          Icons.access_time_rounded,
                          film.sure,
                          'Süre',
                        ),
                        _dikey_cizgi(),
                        _bilgiKolonu(
                          Icons.category_rounded,
                          film.tur.split(' / ')[0],
                          'Tür',
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 28),

                  Text(
                    'Özet',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    film.aciklama,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),

                  const SizedBox(height: 28),

                  Text(
                    'Yönetmen',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  const SizedBox(height: 10),
                  _kisiKarti(
                    film.yonetmen,
                    'Yönetmen',
                    Icons.movie_creation_outlined,
                  ),

                  const SizedBox(height: 28),

                  Text(
                    'Oyuncular',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  const SizedBox(height: 10),
                  ...film.oyuncular.map(
                    (oyuncu) => Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: _kisiKarti(
                        oyuncu,
                        'Oyuncu',
                        Icons.person_outline_rounded,
                      ),
                    ),
                  ),

                  const SizedBox(height: 32),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        setState(() {
                          _favoride = !_favoride;

                          if (_favoride) {
                            widget.favoriyeEkle(widget.film);
                          } else {
                            widget.favoridanCikar(widget.film);
                          }
                        });

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              _favoride
                                  ? '${film.baslik} listeye eklendi!'
                                  : '${film.baslik} listeden çıkarıldı.',
                            ),
                            duration: const Duration(seconds: 2),
                            behavior: SnackBarBehavior.floating,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        );
                      },
                      icon: Icon(
                        _favoride
                            ? Icons.bookmark_remove_rounded
                            : Icons.bookmark_add_rounded,
                        size: 20,
                      ),
                      label: Text(
                        _favoride ? 'Listeden Çıkar' : 'Listeme Ekle',
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _favoride
                            ? Colors.grey[200]
                            : AppTema.birincil,
                        foregroundColor: _favoride
                            ? AppTema.birincil
                            : Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                        elevation: 0,
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),

                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.arrow_back_rounded, size: 18),
                      label: const Text('Geri Dön'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppTema.birincil,
                        side: const BorderSide(color: AppTema.ayirici),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _bilgiKolonu(IconData ikon, String deger, String etiket) {
    return Column(
      children: [
        Icon(ikon, size: 20, color: AppTema.birincil),
        const SizedBox(height: 6),
        Text(
          deger,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: AppTema.birincil,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 2),
        Text(
          etiket,
          style: const TextStyle(fontSize: 11, color: AppTema.ikinciMetin),
        ),
      ],
    );
  }

  Widget _dikey_cizgi() {
    return Container(height: 40, width: 1, color: AppTema.ayirici);
  }

  // Yardımcı widget: kişi kartı
  Widget _kisiKarti(String isim, String rol, IconData ikon) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: AppTema.yuzeY,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTema.ayirici),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppTema.arkaplan,
              shape: BoxShape.circle,
              border: Border.all(color: AppTema.ayirici),
            ),
            child: Icon(ikon, size: 20, color: AppTema.birincil),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                isim,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppTema.birincil,
                ),
              ),
              Text(
                rol,
                style: const TextStyle(
                  fontSize: 12,
                  color: AppTema.ikinciMetin,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
