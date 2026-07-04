import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:saglikli_yasam/servisler/firebaseservice.dart';
import 'package:saglikli_yasam/modeller/tarifmodeli.dart';
import 'package:saglikli_yasam/widgetlar/components/customcard.dart';
import 'package:saglikli_yasam/widgetlar/global/customappbar.dart';

class KategoriEkrani extends StatefulWidget {
  const KategoriEkrani({super.key});

  @override
  KategoriEkraniState createState() => KategoriEkraniState();
}

class KategoriEkraniState extends State<KategoriEkrani> {
  String? seciliKategori;

  final List<Map<String, dynamic>> kategoriListesi = [
    {
      'ad': 'Kahvaltı',
      'ikon': Icons.free_breakfast,
      'renk': Colors.orange,
    },
    {
      'ad': 'Öğle Yemeği',
      'ikon': Icons.lunch_dining,
      'renk': Colors.blue,
    },
    {
      'ad': 'Akşam Yemeği',
      'ikon': Icons.dinner_dining,
      'renk': Colors.purple,
    },
    {
      'ad': 'Atıştırmalık',
      'ikon': Icons.cookie,
      'renk': Colors.teal,
    },
  ];

  Widget Kategorigrid() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 1.5,
        ),
        itemCount: kategoriListesi.length,
        itemBuilder: (context, index) {
          final kategori = kategoriListesi[index];
          final kategoriAdi = kategori['ad'] as String;
          final kategoriIkonu = kategori['ikon'] as IconData;
          final kategoriRengi = kategori['renk'] as Color;
          final seciliMi = seciliKategori == kategoriAdi;

          return GestureDetector(
            onTap: () {
              setState(() {
                if (seciliKategori == kategoriAdi) {
                  seciliKategori = null;
                } else {
                  seciliKategori = kategoriAdi;
                }
              });
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              decoration: BoxDecoration(
                color: seciliMi
                    ? kategoriRengi.withOpacity(0.2)
                    : kategoriRengi.withOpacity(0.08),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: seciliMi ? kategoriRengi : kategoriRengi.withOpacity(0.3),
                  width: seciliMi ? 2.5 : 1,
                ),
                boxShadow: seciliMi
                    ? [
                        BoxShadow(
                          color: kategoriRengi.withOpacity(0.3),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ]
                    : [],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Kategori ikonu
                  Icon(
                    kategoriIkonu,
                    size: 36,
                    color: kategoriRengi,
                  ),
                  const SizedBox(height: 8),
                  // Kategori adı
                  Text(
                    kategoriAdi,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: kategoriRengi,
                    ),
                  ),
                  if (seciliMi)
                    Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Icon(
                        Icons.check_circle,
                        size: 16,
                        color: kategoriRengi,
                      ),
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget Filtrelenmisliste() {
    if (seciliKategori == null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.touch_app, size: 64, color: Colors.grey.shade400),
            const SizedBox(height: 16),
            Text(
              'Tarifleri görmek için bir kategori seçin',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey.shade600,
              ),
            ),
          ],
        ),
      );
    }

    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseService().Tariflerigetir(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (snapshot.hasError) {
          return Center(
            child: Text('Hata: ${snapshot.error}'),
          );
        }

        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
          return const Center(
            child: Text('Henüz tarif eklenmemiş'),
          );
        }

        final tumTarifler = snapshot.data!.docs.map((doc) {
          return TarifModeli.fromSnapshot(doc);
        }).toList();

        final filtrelenmisListe = tumTarifler
            .where((tarif) => tarif.kategori == seciliKategori)
            .toList();

        if (filtrelenmisListe.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.search_off, size: 64, color: Colors.grey.shade400),
                const SizedBox(height: 16),
                Text(
                  '$seciliKategori kategorisinde tarif bulunamadı',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey.shade600,
                  ),
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          itemCount: filtrelenmisListe.length,
          itemBuilder: (context, index) {
            final tarif = filtrelenmisListe[index];
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: CustomCard(
                baslik: tarif.baslik,
                altBaslik: tarif.kategori,
                resimUrl: tarif.resimUrl,
                kalori: tarif.kalori,
                basildiginda: () {
                  Navigator.pushNamed(
                    context,
                    '/detay',
                    arguments: tarif,
                  );
                },
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: Navigator.canPop(context) 
          ? const CustomAppBar(baslik: 'Kategoriler') 
          : null,
      body: Column(
        children: [
          Kategorigrid(),

          if (seciliKategori != null)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                children: [
                  Text(
                    '$seciliKategori Tarifleri',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Spacer(),
                  TextButton.icon(
                    onPressed: () {
                      setState(() {
                        seciliKategori = null;
                      });
                    },
                    icon: const Icon(Icons.clear, size: 18),
                    label: const Text('Temizle'),
                  ),
                ],
              ),
            ),

          Expanded(
            child: Filtrelenmisliste(),
          ),
        ],
      ),
    );
  }
}