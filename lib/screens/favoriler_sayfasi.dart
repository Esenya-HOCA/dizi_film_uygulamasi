import 'package:flutter/material.dart';
import '../models/film.dart';
import '../theme/app_tema.dart';
import 'detay_sayfasi.dart';

class FavorilerSayfasi extends StatelessWidget {
  final List<Film> favoriler;
  final Function(Film) favoridanCikar;
  final Function(Film) favoriyeEkle;

  const FavorilerSayfasi({
    super.key,
    required this.favoriler,
    required this.favoriyeEkle,
    required this.favoridanCikar,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Listem')),
      body: favoriler.isEmpty
          ? _bosListe()
          : ListView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: favoriler.length,
              itemBuilder: (context, index) {
                final film = favoriler[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: GestureDetector(
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => DetaySayfasi(
                          film: film,
                          favoriyeEkle: favoriyeEkle,
                          favoridanCikar: favoridanCikar,
                        ),
                      ),
                    ),
                    child: Container(
                      decoration: BoxDecoration(
                        color: AppTema.yuzeY,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: AppTema.ayirici),
                      ),
                      child: Row(
                        children: [
                          ClipRRect(
                            borderRadius: const BorderRadius.horizontal(
                              left: Radius.circular(14),
                            ),
                            child: Image.network(
                              film.gorselUrl,
                              width: 80,
                              height: 100,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) => Container(
                                width: 80,
                                height: 100,
                                color: AppTema.ayirici,
                                child: const Icon(
                                  Icons.movie_outlined,
                                  color: AppTema.ikinciMetin,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 14),

                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  film.baslik,
                                  style: const TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w700,
                                    color: AppTema.birincil,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  '${film.yil} · ${film.sure}',
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: AppTema.ikinciMetin,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Row(
                                  children: [
                                    const Icon(
                                      Icons.star_rounded,
                                      size: 14,
                                      color: AppTema.yildiz,
                                    ),
                                    const SizedBox(width: 3),
                                    Text(
                                      film.puan.toStringAsFixed(1),
                                      style: const TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                        color: AppTema.birincil,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),

                          IconButton(
                            onPressed: () => favoridanCikar(film),
                            icon: const Icon(
                              Icons.bookmark_remove_rounded,
                              color: AppTema.vurgu,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }

  Widget _bosListe() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.bookmark_border_rounded,
            size: 70,
            color: AppTema.ikinciMetin.withOpacity(0.5),
          ),
          const SizedBox(height: 16),
          const Text(
            'Listeniz boş',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: AppTema.birincil,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Beğendiğiniz film ve dizileri\nlistenize ekleyin.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 14, color: AppTema.ikinciMetin),
          ),
        ],
      ),
    );
  }
}
