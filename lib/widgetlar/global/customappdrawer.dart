import 'package:flutter/material.dart';
import 'package:saglikli_yasam/servisler/sqliteservice.dart';

class CustomAppDrawer extends StatefulWidget {
  final bool temaDurumu;

  final Function(bool) temaDegistir;

  const CustomAppDrawer({
    super.key,
    required this.temaDurumu,
    required this.temaDegistir,
  });

  @override
  State<CustomAppDrawer> createState() => CustomAppDrawerState();
}

class CustomAppDrawerState extends State<CustomAppDrawer> {
  String kullaniciAdi = 'Kullanıcı';
  String kullaniciEposta = 'kullanici@email.com';
  String kullaniciFoto = '';

  final SqliteService sqliteService = SqliteService.instance;

  @override
  void initState() {
    super.initState();
    // Widget oluşturulduğunda profili SQLite'dan yükle
    Profilyukle();
  }

  Future<void> Profilyukle() async {
    try {
      final profil = await sqliteService.Kullanicigetir();
      if (profil != null && mounted) {
        setState(() {
          kullaniciAdi = '${profil!.ad} ${profil.soyad}';
          kullaniciEposta = profil.eposta;
          kullaniciFoto = profil.fotografUrl;
        });
      }
    } catch (e) {
      // Profil yüklenemezse varsayılan değerler kullanılır
      debugPrint('Profil yükleme hatası: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    // Tema durumunu kontrol et
    final bool koyuMod = Theme.of(context).brightness == Brightness.dark;

    return Drawer(
      // Drawer arka plan rengi
      backgroundColor: koyuMod ? const Color(0xFF1E1E1E) : Colors.white,
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          // Drawer başlık alanı - kullanıcı profil bilgileri
          Drawerbaslikwidget(koyuMod),
          // Navigasyon menü öğeleri
          Menuogesi(
            ikon: Icons.home,
            baslik: 'Ana Sayfa',
            rotaAdi: '/',
          ),
          Menuogesi(
            ikon: Icons.grid_view,
            baslik: 'Kategoriler',
            rotaAdi: '/kategori',
          ),
          Menuogesi(
            ikon: Icons.add_circle,
            baslik: 'Tarif Ekle',
            rotaAdi: '/tarifgirisi',
          ),
          Menuogesi(
            ikon: Icons.person,
            baslik: 'Profil',
            rotaAdi: '/profil',
          ),
          // Ayırıcı çizgi
          const Divider(thickness: 1, indent: 16, endIndent: 16),
          // Tema değiştirme anahtarı
          Temadegistirwidget(koyuMod),
        ],
      ),
    );
  }

  Widget Drawerbaslikwidget(bool koyuMod) {
    return DrawerHeader(
      decoration: BoxDecoration(
        // Sağlık temalı yeşil gradient
        gradient: LinearGradient(
          colors: koyuMod
              ? [const Color(0xFF1B5E20), const Color(0xFF2E7D32)]
              : [const Color(0xFF4CAF50), const Color(0xFF81C784)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          // Profil fotoğrafı - Yüzü ortalayacak şekilde ayarlandı
          ClipOval(
            child: kullaniciFoto.isNotEmpty
                ? Image.network(
                    kullaniciFoto,
                    width: 70,
                    height: 70,
                    fit: BoxFit.cover,
                    alignment: const Alignment(0, -0.6), // Yüzü ortalamak için hafif yukarı kaydırır
                  )
                : Container(
                    width: 70,
                    height: 70,
                    color: Colors.white.withAlpha(50),
                    child: const Icon(Icons.person, size: 40, color: Colors.white),
                  ),
          ),
          const SizedBox(height: 10),
          // Kullanıcı adı
          Text(
            kullaniciAdi,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 2),
          // Kullanıcı e-posta
          Text(
            kullaniciEposta,
            style: TextStyle(
              color: Colors.white.withAlpha(200),
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget Menuogesi({
    required IconData ikon,
    required String baslik,
    required String rotaAdi,
  }) {
    final bool koyuMod = Theme.of(context).brightness == Brightness.dark;

    return ListTile(
      leading: Icon(
        ikon,
        color: koyuMod ? const Color(0xFF81C784) : const Color(0xFF4CAF50),
      ),
      title: Text(
        baslik,
        style: TextStyle(
          fontSize: 16,
          color: koyuMod ? Colors.white : Colors.black87,
        ),
      ),
      // Tıklama olayı - önce drawer'ı kapat, sonra rota ile geç
      onTap: () {
        Navigator.pop(context); // Önce drawer'ı kapat
        Navigator.pushNamed(context, rotaAdi); // Sonra sayfaya git
      },
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 2),
    );
  }

  Widget Temadegistirwidget(bool koyuMod) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: SwitchListTile(
        // Tema ikonu
        secondary: Icon(
          widget.temaDurumu ? Icons.dark_mode : Icons.light_mode,
          color: koyuMod ? const Color(0xFF81C784) : const Color(0xFF4CAF50),
        ),
        // Tema etiketi
        title: Text(
          widget.temaDurumu ? 'Koyu Mod' : 'Açık Mod',
          style: TextStyle(
            fontSize: 16,
            color: koyuMod ? Colors.white : Colors.black87,
          ),
        ),
        // Tema durumu değeri
        value: widget.temaDurumu,
        // Tema değiştiğinde callback'i çağır
        onChanged: (bool yeniDeger) {
          widget.temaDegistir(yeniDeger);
        },
        // Anahtar renkleri
        activeColor: const Color(0xFF4CAF50),
        activeTrackColor: const Color(0xFF81C784),
      ),
    );
  }
}