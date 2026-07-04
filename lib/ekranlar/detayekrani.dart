import 'package:flutter/material.dart';
import 'package:saglikli_yasam/servisler/firebaseservice.dart';
import 'package:saglikli_yasam/modeller/tarifmodeli.dart';

class DetayEkrani extends StatelessWidget {
  const DetayEkrani({super.key});


  Color Kategorirenginigetir(String kategori) {
    switch (kategori) {
      case 'Kahvaltı':
        return Colors.orange;
      case 'Öğle Yemeği':
        return Colors.blue;
      case 'Akşam Yemeği':
        return Colors.purple;
      case 'Atıştırmalık':
        return Colors.teal;
      default:
        return Colors.grey;
    }
  }

  IconData Kategoriikonunugetir(String kategori) {
    switch (kategori) {
      case 'Kahvaltı':
        return Icons.free_breakfast;
      case 'Öğle Yemeği':
        return Icons.lunch_dining;
      case 'Akşam Yemeği':
        return Icons.dinner_dining;
      case 'Atıştırmalık':
        return Icons.cookie;
      default:
        return Icons.restaurant;
    }
  }

  Widget Detayappbar(TarifModeli tarif) {
    return SliverAppBar(
      expandedHeight: 300,
      pinned: true,
      backgroundColor: Colors.green.shade700,
      leading: Builder(
        builder: (context) => IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      flexibleSpace: FlexibleSpaceBar(
        title: Text(
          tarif.baslik,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            shadows: [
              Shadow(
                offset: Offset(0, 1),
                blurRadius: 4,
                color: Colors.black54,
              ),
            ],
          ),
        ),
        background: tarif.resimUrl.isNotEmpty
            ? Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                    tarif.resimUrl,
                    fit: BoxFit.cover,
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return Center(
                        child: CircularProgressIndicator(
                          value: loadingProgress.expectedTotalBytes != null
                              ? loadingProgress.cumulativeBytesLoaded /
                                  loadingProgress.expectedTotalBytes!
                              : null,
                        ),
                      );
                    },
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: Colors.green.shade100,
                        child: const Icon(
                          Icons.broken_image,
                          size: 64,
                          color: Colors.grey,
                        ),
                      );
                    },
                  ),
                  const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Colors.transparent, Colors.black54],
                      ),
                    ),
                  ),
                ],
              )
            : Container(
                color: Colors.green.shade200,
                child: const Icon(
                  Icons.restaurant,
                  size: 80,
                  color: Colors.white,
                ),
              ),
      ),
    );
  }

  Widget Detayicerik(TarifModeli tarif, BuildContext context) {
    final kategoriRengi = Kategorirenginigetir(tarif.kategori);

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Kategori rozeti ve kalori bilgisi satırı
          Row(
            children: [
              // Kategori rozeti
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  color: kategoriRengi.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: kategoriRengi, width: 1),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Kategoriikonunugetir(tarif.kategori),
                      size: 18,
                      color: kategoriRengi,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      tarif.kategori,
                      style: TextStyle(
                        color: kategoriRengi,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),

              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.red.shade50,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.red.shade300, width: 1),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.local_fire_department,
                        size: 18, color: Colors.red.shade600),
                    const SizedBox(width: 6),
                    Text(
                      '${tarif.kalori} kcal',
                      style: TextStyle(
                        color: Colors.red.shade700,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),

          const Text(
            'Tarif Açıklaması',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 12),

          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.grey.shade50,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey.shade200),
            ),
            child: Text(
              tarif.aciklama,
              style: const TextStyle(
                fontSize: 16,
                height: 1.6,
                color: Colors.black87,
              ),
            ),
          ),

          const SizedBox(height: 24),

          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.green.shade50,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.green.shade200),
            ),
            child: Row(
              children: [
                Icon(Icons.calendar_today,
                    size: 20, color: Colors.green.shade700),
                const SizedBox(width: 10),
                Text(
                  'Eklenme Tarihi: ${tarif.tarih}',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.green.shade800,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),

          // Alt boşluk - silme butonu için yer bırak
          const SizedBox(height: 80),
        ],
      ),
    );
  }

  Widget Silmebutonu(String tarifId, BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade300,
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: ElevatedButton.icon(
        onPressed: () => Silmedialogugoster(context, tarifId),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.red.shade600,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        icon: const Icon(Icons.delete_outline),
        label: const Text(
          'Tarifi Sil',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  void Silmedialogugoster(BuildContext ctx, String tarifId) {
    showDialog(
      context: ctx,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Tarifi Sil'),
          content: const Text(
            'Bu tarifi silmek istediğinizden emin misiniz? Bu işlem geri alınamaz.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('İptal'),
            ),
            ElevatedButton(
              onPressed: () async {
                await FirebaseService().Tarifsil(tarifId);
                if (ctx.mounted) {
                  Navigator.pop(dialogContext); // Dialogu kapat
                  Navigator.pop(ctx); // Detay ekranından geri dön
                  ScaffoldMessenger.of(ctx).showSnackBar(
                    const SnackBar(
                      content: Text('Tarif başarıyla silindi'),
                      backgroundColor: Colors.green,
                    ),
                  );
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              child: const Text('Sil'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final tarif =
        ModalRoute.of(context)!.settings.arguments as TarifModeli;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          Detayappbar(tarif),
          SliverToBoxAdapter(
            child: Detayicerik(tarif, context),
          ),
        ],
      ),
      bottomNavigationBar: Silmebutonu(tarif.id ?? '', context),
    );
  }
}