// Supabase Storage servisi - Resim yükleme ve silme işlemleri
// BIM324 Final - 030123009 Ömer Faruk Erdoğdu

import 'dart:io';
import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  static final SupabaseService ornek = SupabaseService.internal();

  factory SupabaseService() {
    return ornek;
  }

  // Internal constructor
  SupabaseService.internal();

  final SupabaseClient client = Supabase.instance.client;

  // Bucket adı
  final String bucketAdi = 'resimler';

  // Resim yükleme fonksiyonu - URL döndürür
  Future<String> Resimyukle(File dosya) async {
    // Dosya uzantısını al
    final uzanti = dosya.path.split('.').last;
    // Özel karakter ve boşluk hatalarını önlemek için temiz dosya adı oluştur
    final dosyaAdi = '${DateTime.now().millisecondsSinceEpoch}.$uzanti';

    // Supabase Storage'a yükle
    await client.storage.from(bucketAdi).upload(dosyaAdi, dosya);

    // Public URL al ve döndür
    final url = client.storage.from(bucketAdi).getPublicUrl(dosyaAdi);
    return url;
  }

  // Resim silme fonksiyonu
  Future<void> Resimsil(String dosyaAdi) async {
    await client.storage.from(bucketAdi).remove([dosyaAdi]);
  }
}