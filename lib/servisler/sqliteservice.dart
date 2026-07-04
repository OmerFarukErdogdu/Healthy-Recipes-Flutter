

import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:saglikli_yasam/modeller/kullanicimodeli.dart';

class SqliteService {
  static final SqliteService instance = SqliteService.internal();

  SqliteService.internal();

  Database? veritabani;

  final String veritabaniAdi = 'saglikli_yasam.db';

  final String tabloAdi = 'kullanicilar';

  Future<Database> get database async {
    if (veritabani != null) return veritabani!;
    veritabani = await Veritabanibaslat();
    return veritabani!;
  }


  Future<Database> Veritabanibaslat() async {
    final yol = join(await getDatabasesPath(), veritabaniAdi);
    return await openDatabase(
      yol,
      version: 1,
      onCreate: (db, version) async {
        // Kullanıcılar tablosunu oluştur
        await db.execute('''
          CREATE TABLE $tabloAdi(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            ad TEXT NOT NULL,
            soyad TEXT NOT NULL,
            eposta TEXT NOT NULL,
            fotografUrl TEXT
          )
        ''');

        // Varsayılan kullanıcı ekle
        await db.insert(tabloAdi, {
          'ad': 'Ömer Faruk',
          'soyad': 'Erdoğdu',
          'eposta': 'eposta@example.com',
          'fotografUrl': '',
        });
      },
    );
  }

  // Kullanıcı ekleme fonksiyonu
  Future<int> Kullaniciekle(KullaniciModeli kullanici) async {
    final db = await database;
    return await db.insert(tabloAdi, kullanici.toMap());
  }

  // Kullanıcı getirme fonksiyonu
  Future<KullaniciModeli?> Kullanicigetir() async {
    final db = await database;
    final sonuc = await db.query(tabloAdi, limit: 1);
    if (sonuc.isNotEmpty) {
      return KullaniciModeli.fromMap(sonuc.first);
    }
    return null;
  }

  // Kullanıcı güncelleme fonksiyonu
  Future<int> Kullaniciguncelle(KullaniciModeli kullanici) async {
    final db = await database;
    return await db.update(
      tabloAdi,
      kullanici.toMap(),
      where: 'id = ?',
      whereArgs: [kullanici.id],
    );
  }
}