import 'package:flutter/material.dart';
import '../models/film.dart';
import '../theme/app_tema.dart';
import 'ana_sayfa.dart';
import 'favoriler_sayfasi.dart';

class AnaNavigasyon extends StatefulWidget {
  const AnaNavigasyon({super.key});

  @override
  State<AnaNavigasyon> createState() => _AnaNavigasyonState();
}

class _AnaNavigasyonState extends State<AnaNavigasyon> {
  int _aktifSayfa = 0;

  final List<Film> _favoriler = [];

  void _favoriyeEkle(Film film) {
    setState(() {
      if (!_favoriler.any((f) => f.id == film.id)) {
        _favoriler.add(film);
      }
    });
  }

  void _favoridanCikar(Film film) {
    setState(() {
      _favoriler.removeWhere((f) => f.id == film.id);
    });
  }

  @override
  Widget build(BuildContext context) {
    final sayfalar = [
      AnaSayfa(favoriyeEkle: _favoriyeEkle, favoridanCikar: _favoridanCikar),
      FavorilerSayfasi(
        favoriler: _favoriler,
        favoriyeEkle: _favoriyeEkle,
        favoridanCikar: _favoridanCikar,
      ),
    ];
    return Scaffold(
      body: IndexedStack(index: _aktifSayfa, children: sayfalar),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: AppTema.ayirici, width: 1)),
        ),
        child: BottomNavigationBar(
          currentIndex: _aktifSayfa,
          onTap: (index) => setState(() => _aktifSayfa = index),
          backgroundColor: AppTema.yuzeY,
          selectedItemColor: AppTema.birincil,
          unselectedItemColor: AppTema.ikinciMetin,
          selectedFontSize: 11,
          unselectedFontSize: 11,
          elevation: 0,
          items: [
            const BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              activeIcon: Icon(Icons.home_rounded),
              label: 'Keşfet',
            ),
            BottomNavigationBarItem(
              icon: Badge(
                isLabelVisible: _favoriler.isNotEmpty,
                label: Text('${_favoriler.length}'),
                child: const Icon(Icons.bookmark_border_rounded),
              ),
              activeIcon: Badge(
                isLabelVisible: _favoriler.isNotEmpty,
                label: Text('${_favoriler.length}'),
                child: const Icon(Icons.bookmark_rounded),
              ),
              label: 'Listem',
            ),
          ],
        ),
      ),
    );
  }
}
