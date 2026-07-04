import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String baslik;

  const CustomAppBar({super.key, this.baslik = 'Sağlıklı Yemek Tarifleri'});

  @override
  Widget build(BuildContext context) {
    // Tema durumunu kontrol et (koyu/açık mod)
    final bool koyuMod = Theme.of(context).brightness == Brightness.dark;

    return AppBar(
      // Başlık ortalanmış şekilde gösterilir
      centerTitle: true,
      title: Text(
        baslik,
        style: const TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.bold,
          letterSpacing: 0.5,
          color: Colors.white,
        ),
      ),
      // Sağlık temalı yeşil gradient arka plan
      flexibleSpace: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: koyuMod
                ? [const Color(0xFF1B5E20), const Color(0xFF2E7D32)]
                : [const Color(0xFF4CAF50), const Color(0xFF81C784)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
      ),
      // Gölge efekti
      elevation: 4,
      shadowColor: const Color(0xFF4CAF50).withAlpha(100),
      // İkon rengi beyaz olarak ayarlandı
      iconTheme: const IconThemeData(color: Colors.white),
      backgroundColor: Colors.transparent,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}