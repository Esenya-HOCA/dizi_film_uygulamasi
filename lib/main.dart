import 'package:flutter/material.dart';
import 'theme/app_tema.dart';
import 'screens/ana_navigasyon.dart';

void main() {
  runApp(const DiziFilmApp());
}

class DiziFilmApp extends StatelessWidget {
  const DiziFilmApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Film&Dizi',
      debugShowCheckedModeBanner: false,
      theme: AppTema.tema,

      initialRoute: '/',
      routes: {'/': (context) => const AnaNavigasyon()},
    );
  }
}
