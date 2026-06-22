import 'package:flutter/material.dart';
import '../theme/app_tema.dart';

class PuanYildizlari extends StatelessWidget {
  final double puan;

  const PuanYildizlari({super.key, required this.puan});

  @override
  Widget build(BuildContext context) {
    final double yildizPuan = puan / 2;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (index) {
        if (index < yildizPuan.floor()) {
          return const Icon(
            Icons.star_rounded,
            size: 18,
            color: AppTema.yildiz,
          );
        } else if (index < yildizPuan) {
          return const Icon(
            Icons.star_half_rounded,
            size: 18,
            color: AppTema.yildiz,
          );
        } else {
          return const Icon(
            Icons.star_outline_rounded,
            size: 18,
            color: AppTema.ikinciMetin,
          );
        }
      }),
    );
  }
}
