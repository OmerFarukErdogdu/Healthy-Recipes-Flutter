import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:saglikli_yasam/servisler/firebaseservice.dart';
import 'package:saglikli_yasam/modeller/tarifmodeli.dart';
import 'package:saglikli_yasam/widgetlar/components/customcard.dart';

class AnaEkran extends StatelessWidget {
  const AnaEkran({super.key});

  Widget Tariflistesi() {
    return StreamBuilder<QuerySnapshot>(
      // Firebase servisinden tarifleri dinle
      stream: FirebaseService().Tariflerigetir(),
      builder: (context, snapshot) {

        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }


        if (snapshot.hasError) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.error_outline, size: 64, color: Colors.red),
                const SizedBox(height: 16),
                Text(
                  'Bir hata oluştu: ${snapshot.error}',
                  style: const TextStyle(fontSize: 16),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          );
        }

        // Veri yoksa veya boşsa
        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.restaurant_menu, size: 80, color: Colors.grey.shade400),
                const SizedBox(height: 16),
                Text(
                  'Henüz tarif eklenmemiş',
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.grey.shade600,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Yeni tarif eklemek için + butonuna basın',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey.shade500,
                  ),
                ),
              ],
            ),
          );
        }

        final tarifListesi = snapshot.data!.docs.map((doc) {
          return TarifModeli.fromSnapshot(doc);
        }).toList();

        return ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: tarifListesi.length,
          itemBuilder: (context, index) {
            final tarif = tarifListesi[index];
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: CustomCard(
                baslik: tarif.baslik,
                altBaslik: tarif.kategori,
                resimUrl: tarif.resimUrl,
                kalori: tarif.kalori,
                // Karta tıklanınca detay ekranına git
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
      body: Tariflistesi(),
      // Yeni tarif ekleme butonu
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, '/tarifgirisi');
        },
        backgroundColor: Colors.green.shade600,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}