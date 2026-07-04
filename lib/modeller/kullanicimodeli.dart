// Kullanıcı modeli - SQLite için kullanılan veri modeli


class KullaniciModeli {
  int? id; // SQLite otomatik artan ID
  final String ad; // Kullanıcı adı
  final String soyad; // Kullanıcı soyadı
  final String eposta; // E-posta adresi
  final String fotografUrl; // Profil fotoğrafı URL'si

  // Constructor
  KullaniciModeli({
    this.id,
    required this.ad,
    required this.soyad,
    required this.eposta,
    required this.fotografUrl,
  });

  // SQLite'a yazmak için Map'e dönüştürme
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'ad': ad,
      'soyad': soyad,
      'eposta': eposta,
      'fotografUrl': fotografUrl,
    };
  }

  // Map'ten KullaniciModeli oluşturma
  factory KullaniciModeli.fromMap(Map<String, dynamic> map) {
    return KullaniciModeli(
      id: map['id'],
      ad: map['ad'] ?? '',
      soyad: map['soyad'] ?? '',
      eposta: map['eposta'] ?? '',
      fotografUrl: map['fotografUrl'] ?? '',
    );
  }
}