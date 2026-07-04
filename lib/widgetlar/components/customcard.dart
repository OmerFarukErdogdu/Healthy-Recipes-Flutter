import 'package:flutter/material.dart';

class CustomCard extends StatelessWidget {
  final String baslik;

  final String altBaslik;

  final String resimUrl;

  final int kalori;

  final VoidCallback basildiginda;

  const CustomCard({
    super.key,
    required this.baslik,
    required this.altBaslik,
    required this.resimUrl,
    required this.kalori,
    required this.basildiginda,
  });

  @override
  Widget build(BuildContext context) {
    // Tema durumunu kontrol et
    final bool koyuMod = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: GestureDetector(
        // Kart tıklama olayı
        onTap: basildiginda,
        child: Card(
          // Yuvarlatılmış köşeler (borderRadius: 16)
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          // Gölge efekti
          elevation: 4,
          shadowColor: const Color(0xFF4CAF50).withAlpha(60),
          // Kart arka plan rengi
          color: koyuMod ? const Color(0xFF2C2C2C) : Colors.white,
          // İçerik kırpma - resim köşelerden taşmasın
          clipBehavior: Clip.antiAlias,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Resim alanı
              Resimalani(koyuMod),
              // Bilgi alanı (başlık, alt başlık, kalori)
              Bilgialani(koyuMod),
            ],
          ),
        ),
      ),
    );
  }

  Widget Resimalani(bool koyuMod) {
    return SizedBox(
      height: 180,
      width: double.infinity,
      child: resimUrl.isNotEmpty
          ? Image.network(
              resimUrl,
              fit: BoxFit.cover,
              // Resim yüklenirken gösterilen placeholder
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return Container(
                  color: koyuMod
                      ? const Color(0xFF1B5E20).withAlpha(30)
                      : const Color(0xFF4CAF50).withAlpha(20),
                  child: Center(
                    child: CircularProgressIndicator(
                      value: loadingProgress.expectedTotalBytes != null
                          ? loadingProgress.cumulativeBytesLoaded /
                              loadingProgress.expectedTotalBytes!
                          : null,
                      color: const Color(0xFF4CAF50),
                    ),
                  ),
                );
              },
              // Resim yüklenemezse placeholder göster
              errorBuilder: (context, error, stackTrace) {
                return Placeholderresim(koyuMod);
              },
            )
          : Placeholderresim(koyuMod),
    );
  }

  Widget Placeholderresim(bool koyuMod) {
    return Container(
      color: koyuMod
          ? const Color(0xFF1B5E20).withAlpha(40)
          : const Color(0xFF4CAF50).withAlpha(25),
      child: Center(
        child: Icon(
          Icons.restaurant_menu,
          size: 60,
          color: koyuMod
              ? const Color(0xFF81C784).withAlpha(150)
              : const Color(0xFF4CAF50).withAlpha(100),
        ),
      ),
    );
  }

  Widget Bilgialani(bool koyuMod) {
    return Padding(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Başlık ve kalori rozeti satırı
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Tarif başlığı
              Expanded(
                child: Text(
                  baslik,
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: koyuMod ? Colors.white : Colors.black87,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 8),
              // Kalori rozeti
              Kalorirozeti(koyuMod),
            ],
          ),
          const SizedBox(height: 6),
          // Kategori alt başlığı
          Row(
            children: [
              Icon(
                Icons.category_outlined,
                size: 16,
                color: koyuMod
                    ? const Color(0xFF81C784)
                    : const Color(0xFF4CAF50),
              ),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  altBaslik,
                  style: TextStyle(
                    fontSize: 14,
                    color: koyuMod ? Colors.grey[400] : Colors.grey[600],
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget Kalorirozeti(bool koyuMod) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        // Sağlık yeşili arka plan (hafif şeffaf)
        color: koyuMod
            ? const Color(0xFF1B5E20).withAlpha(180)
            : const Color(0xFF4CAF50).withAlpha(30),
        borderRadius: BorderRadius.circular(20),
        // İnce yeşil kenarlık
        border: Border.all(
          color: const Color(0xFF4CAF50).withAlpha(80),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.local_fire_department,
            size: 16,
            color: koyuMod
                ? const Color(0xFF81C784)
                : const Color(0xFF4CAF50),
          ),
          const SizedBox(width: 3),
          Text(
            '$kalori kcal',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: koyuMod
                  ? const Color(0xFF81C784)
                  : const Color(0xFF4CAF50),
            ),
          ),
        ],
      ),
    );
  }
}