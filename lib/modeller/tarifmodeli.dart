 // Tarif modeli - Firebase Firestore için kullanılan veri modeli
// BIM324 Final - 030123009 Ömer Faruk Erdoğdu

import 'package:cloud_firestore/cloud_firestore.dart';

class TarifModeli {
  String? id; // Firestore doküman ID'si
  final String baslik; // Tarif başlığı
  final String aciklama; // Tarif açıklaması
  final String kategori; // Kahvalti, Ogle, Aksam, Atistirmalik
  final String resimUrl; // Supabase storage'dan gelen resim URL'si
  final int kalori; // Kalori değeri
  final String tarih; // Eklenme tarihi

  // Constructor
  TarifModeli({
    this.id,
    required this.baslik,
    required this.aciklama,
    required this.kategori,
    required this.resimUrl,
    required this.kalori,
    required this.tarih,
  });

  // Firestore'a yazmak için Map'e dönüştürme
  Map<String, dynamic> toMap() {
    return {
      'baslik': baslik,
      'aciklama': aciklama,
      'kategori': kategori,
      'resimUrl': resimUrl,
      'kalori': kalori,
      'tarih': tarih,
    };
  }

  // Map'ten TarifModeli oluşturma
  factory TarifModeli.fromMap(Map<String, dynamic> map) {
    return TarifModeli(
      baslik: map['baslik'] ?? '',
      aciklama: map['aciklama'] ?? '',
      kategori: map['kategori'] ?? '',
      resimUrl: map['resimUrl'] ?? '',
      kalori: map['kalori'] ?? 0,
      tarih: map['tarih'] ?? '',
    );
  }

  // Firestore DocumentSnapshot'tan TarifModeli oluşturma
  factory TarifModeli.fromSnapshot(DocumentSnapshot doc) {
    final map = doc.data() as Map<String, dynamic>;
    return TarifModeli(
      id: doc.id,
      baslik: map['baslik'] ?? '',
      aciklama: map['aciklama'] ?? '',
      kategori: map['kategori'] ?? '',
      resimUrl: map['resimUrl'] ?? '',
      kalori: map['kalori'] ?? 0,
      tarih: map['tarih'] ?? '',
    );
  }
}