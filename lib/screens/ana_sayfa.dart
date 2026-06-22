import 'package:flutter/material.dart';
import '../data/film_verisi.dart';
import '../models/film.dart';
import '../theme/app_tema.dart';
import '../widgets/film_karti.dart';
import 'detay_sayfasi.dart';

class AnaSayfa extends StatefulWidget {
  final Function(Film) favoriyeEkle;
  final Function(Film) favoridanCikar;

  const AnaSayfa({
    super.key,
    required this.favoriyeEkle,
    required this.favoridanCikar,
  });

  @override
  State<AnaSayfa> createState() => _AnaSayfaState();
}

class _AnaSayfaState extends State<AnaSayfa> {
  List<Film> _tumFilmler = [];
  List<Film> _gosterilen = [];
  String _aktifFiltre = 'Tümü';
  final TextEditingController _aramaController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _tumFilmler = FilmVerisi.tumFilmleriGetir();
    _gosterilen = _tumFilmler;
  }

  @override
  void dispose() {
    _aramaController.dispose();
    super.dispose();
  }

  void _filtrele(String aramaKelimesi) {
    setState(() {
      List<Film> taban = _tumFilmler;

      if (_aktifFiltre == 'Film') {
        taban = taban.where((f) => !f.diziMi).toList();
      } else if (_aktifFiltre == 'Dizi') {
        taban = taban.where((f) => f.diziMi).toList();
      }

      if (aramaKelimesi.isNotEmpty) {
        taban = taban
            .where(
              (f) =>
                  f.baslik.toLowerCase().contains(
                    aramaKelimesi.toLowerCase(),
                  ) ||
                  f.tur.toLowerCase().contains(aramaKelimesi.toLowerCase()),
            )
            .toList();
      }

      _gosterilen = taban;
    });
  }

  void _filtreSecimi(String filtre) {
    setState(() => _aktifFiltre = filtre);
    _filtrele(_aramaController.text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dizi&Film'),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.bookmark_border_rounded, color: AppTema.birincil),
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 16),
            child: Text(
              'Film & Dizi\nDünyasını Keşfet',
              style: Theme.of(context).textTheme.headlineLarge,
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: TextField(
              controller: _aramaController,
              onChanged: _filtrele,
              decoration: InputDecoration(
                hintText: 'Film veya dizi ara...',
                prefixIcon: const Icon(
                  Icons.search_rounded,
                  color: AppTema.ikinciMetin,
                  size: 20,
                ),
                suffixIcon: _aramaController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(
                          Icons.clear_rounded,
                          size: 18,
                          color: AppTema.ikinciMetin,
                        ),
                        onPressed: () {
                          _aramaController.clear();
                          _filtrele('');
                        },
                      )
                    : null,
              ),
            ),
          ),

          const SizedBox(height: 16),

          Padding(
            padding: const EdgeInsets.only(left: 20),
            child: Row(
              children: ['Tümü', 'Film', 'Dizi'].map((filtre) {
                final secili = _aktifFiltre == filtre;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: GestureDetector(
                    onTap: () => _filtreSecimi(filtre),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: secili ? AppTema.birincil : AppTema.yuzeY,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: secili ? AppTema.birincil : AppTema.ayirici,
                        ),
                      ),
                      child: Text(
                        filtre,
                        style: TextStyle(
                          color: secili ? Colors.white : AppTema.birincil,
                          fontSize: 13,
                          fontWeight: secili
                              ? FontWeight.w600
                              : FontWeight.w400,
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),

          Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 4),
            child: Text(
              '${_gosterilen.length} içerik',
              style: Theme.of(context).textTheme.labelSmall,
            ),
          ),

          Expanded(
            child: _gosterilen.isEmpty
                ? _bosEkran()
                : GridView.builder(
                    padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 14,
                          mainAxisSpacing: 14,
                          childAspectRatio: 0.62,
                        ),
                    itemCount: _gosterilen.length,
                    itemBuilder: (context, index) {
                      final film = _gosterilen[index];
                      return FilmKarti(
                        film: film,
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => DetaySayfasi(
                              film: film,
                              favoriyeEkle: widget.favoriyeEkle,
                              favoridanCikar: widget.favoridanCikar,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _bosEkran() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.search_off_rounded,
            size: 60,
            color: AppTema.ikinciMetin,
          ),
          const SizedBox(height: 16),
          Text(
            '"${_aramaController.text}" için\nsonuç bulunamadı',
            style: const TextStyle(color: AppTema.ikinciMetin, fontSize: 14),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
