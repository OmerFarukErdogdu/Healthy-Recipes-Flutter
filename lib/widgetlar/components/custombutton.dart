import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final String yazi;

  final IconData? ikon;

  final VoidCallback basildiginda;

  final Color? renk;

  const CustomButton({
    super.key,
    required this.yazi,
    this.ikon,
    required this.basildiginda,
    this.renk,
  });

  @override
  Widget build(BuildContext context) {
    // Buton rengi belirlenir - parametre yoksa tema yeşili kullanılır
    final Color butonRengi = renk ?? const Color(0xFF4CAF50);

    return Padding(
      // Buton çevresine boşluk
      padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
      child: ElevatedButton(
        onPressed: basildiginda,
        style: ElevatedButton.styleFrom(
          // Buton arka plan rengi
          backgroundColor: butonRengi,
          // Buton üzerindeki metin/ikon rengi
          foregroundColor: Colors.white,
          // İç boşluk
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 24),
          // Yuvarlatılmış köşeler (borderRadius: 12)
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          // Gölge yüksekliği
          elevation: 3,
          // Gölge rengi
          shadowColor: butonRengi.withAlpha(100),
        ),
        // İkon varsa ikon + yazı, yoksa sadece yazı göster
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // İkon opsiyonel olarak gösterilir
            if (ikon != null) ...[
              Icon(ikon, size: 20),
              const SizedBox(width: 8),
            ],
            // Buton yazısı
            Text(
              yazi,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.3,
              ),
            ),
          ],
        ),
      ),
    );
  }
}