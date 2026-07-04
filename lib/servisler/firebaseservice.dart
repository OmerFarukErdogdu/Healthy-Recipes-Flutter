// Firebase Firestore servisi - Tarif CRUD işlemleri
// BIM324 Final - 030123009 Ömer Faruk Erdoğdu

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:saglikli_yasam/modeller/tarifmodeli.dart';

class FirebaseService {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  final String koleksiyonAdi = 'Tarifler';

  // Tarif ekleme fonksiyonu
  Future<void> Tarifekle(TarifModeli tarif) async {
    await firestore.collection(koleksiyonAdi).add(tarif.toMap());
  }

  Stream<QuerySnapshot> Tariflerigetir() {
    return firestore.collection(koleksiyonAdi).snapshots();
  }

  // Tarif silme fonksiyonu
  Future<void> Tarifsil(String id) async {
    await firestore.collection(koleksiyonAdi).doc(id).delete();
  }

  // Tarif güncelleme fonksiyonu
  Future<void> Tarifguncelle(String id, Map<String, dynamic> veri) async {
    await firestore.collection(koleksiyonAdi).doc(id).update(veri);
  }
}