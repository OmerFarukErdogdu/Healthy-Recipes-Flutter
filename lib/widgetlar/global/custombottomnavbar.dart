import 'package:flutter/material.dart';

class CustomBottomNavBar extends StatelessWidget {
  final int seciliIndeks;

  final Function(int) sekmeDegistir;

  const CustomBottomNavBar({
    super.key,
    required this.seciliIndeks,
    required this.sekmeDegistir,
  });

  @override
  Widget build(BuildContext context) {
    // Tema durumunu kontrol et
    final bool koyuMod = Theme.of(context).brightness == Brightness.dark;

    return Container(
      // Üst kısma hafif gölge efekti
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(25),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: BottomNavigationBar(
        // Şu an seçili olan sekme
        currentIndex: seciliIndeks,
        // Sekme değiştiğinde callback çağır
        onTap: sekmeDegistir,
        // Navigasyon çubuğu tipi - sabit (tüm etiketler gösterilir)
        type: BottomNavigationBarType.fixed,
        // Sağlık temalı yeşil renk paleti
        selectedItemColor:
            koyuMod ? const Color(0xFF81C784) : const Color(0xFF4CAF50),
        unselectedItemColor: koyuMod ? Colors.grey[400] : Colors.grey[600],
        // Seçili etiket stili
        selectedLabelStyle: const TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
        unselectedLabelStyle: const TextStyle(fontSize: 11),
        // Arka plan rengi
        backgroundColor: koyuMod ? const Color(0xFF1E1E1E) : Colors.white,
        elevation: 0,
        // Navigasyon sekmeleri
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Ana Sayfa',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.grid_view_outlined),
            activeIcon: Icon(Icons.grid_view),
            label: 'Kategoriler',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.add_circle_outline),
            activeIcon: Icon(Icons.add_circle),
            label: 'Ekle',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}