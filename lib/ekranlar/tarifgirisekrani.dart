import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:saglikli_yasam/servisler/firebaseservice.dart';
import 'package:saglikli_yasam/servisler/supabaseservice.dart';
import 'package:saglikli_yasam/modeller/tarifmodeli.dart';
import 'package:saglikli_yasam/widgetlar/components/custombutton.dart';

class TarifGirisEkrani extends StatefulWidget {
  const TarifGirisEkrani({super.key});

  @override
  TarifGirisEkraniState createState() => TarifGirisEkraniState();
}

class TarifGirisEkraniState extends State<TarifGirisEkrani> {
  // Form anahtarı - validasyon için
  final formAnahtari = GlobalKey<FormState>();

  // Metin kontrol cihazları
  final baslikKontrolcusu = TextEditingController();
  final aciklamaKontrolcusu = TextEditingController();
  final kaloriKontrolcusu = TextEditingController();

  // Seçili kategori
  String? seciliKategori;

  // Galeriden seçilen resim dosyası
  File? secilenResim;

  // Yükleme durumu
  bool yukleniyor = false;

  // Kategori seçenekleri
  final List<String> kategoriSecenekleri = [
    'Kahvaltı',
    'Öğle Yemeği',
    'Akşam Yemeği',
    'Atıştırmalık',
  ];

  @override
  void dispose() {
    baslikKontrolcusu.dispose();
    aciklamaKontrolcusu.dispose();
    kaloriKontrolcusu.dispose();
    super.dispose();
  }

  Future<void> Resimyukle() async {
    final picker = ImagePicker();
    final secilenDosya = await picker.pickImage(
      source: ImageSource.gallery,
      maxWidth: 1024,
      maxHeight: 1024,
      imageQuality: 85,
    );

    if (secilenDosya != null) {
      setState(() {
        secilenResim = File(secilenDosya.path);
      });
    }
  }

  Future<void> Tarifkaydet() async {
    // Form validasyonunu kontrol et
    if (!formAnahtari.currentState!.validate()) return;

    if (seciliKategori == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Lütfen bir kategori seçin'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    setState(() {
      yukleniyor = true;
    });

    try {
      String resimUrl = '';

      if (secilenResim != null) {
        resimUrl = await SupabaseService().Resimyukle(secilenResim!);
      }

      final yeniTarif = TarifModeli(
        id: '', // Firebase otomatik ID oluşturacak
        baslik: baslikKontrolcusu.text.trim(),
        aciklama: aciklamaKontrolcusu.text.trim(),
        kategori: seciliKategori!,
        kalori: int.tryParse(kaloriKontrolcusu.text.trim()) ?? 0,
        resimUrl: resimUrl,
        tarih: DateTime.now().toString().substring(0, 10),
      );

      await FirebaseService().Tarifekle(yeniTarif);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Tarif başarıyla kaydedildi! 🎉'),
            backgroundColor: Colors.green,
            duration: Duration(seconds: 2),
          ),
        );
        // Geri dön veya formu temizle (Eğer alt menüden açıldıysa pop yapılamaz)
        if (Navigator.canPop(context)) {
          Navigator.pop(context);
        } else {
          // Formu temizle
          formAnahtari.currentState?.reset();
          baslikKontrolcusu.clear();
          aciklamaKontrolcusu.clear();
          kaloriKontrolcusu.clear();
          setState(() {
            seciliKategori = null;
            secilenResim = null;
          });
        }
      }
    } catch (hata) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Hata oluştu: $hata'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          yukleniyor = false;
        });
      }
    }
  }

  Widget Resimsecici() {
    return GestureDetector(
      onTap: Resimyukle,
      child: Container(
        height: 200,
        decoration: BoxDecoration(
          color: Colors.grey.shade100,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: Colors.grey.shade300,
            width: 2,
          ),
        ),
        child: secilenResim != null
            ? ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    // Seçilen resmi göster
                    Image.file(
                      secilenResim!,
                      fit: BoxFit.cover,
                    ),
                    // Değiştir ikonu
                    Positioned(
                      bottom: 8,
                      right: 8,
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.black54,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(
                          Icons.edit,
                          color: Colors.white,
                          size: 20,
                        ),
                      ),
                    ),
                  ],
                ),
              )
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.add_photo_alternate_outlined,
                    size: 56,
                    color: Colors.grey.shade500,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Resim Seçmek İçin Dokunun',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey.shade600,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Galeriden bir resim seçin',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey.shade500,
                    ),
                  ),
                ],
              ),
      ),
    );
  }

  Widget Formalani({
    required TextEditingController kontrolcu,
    required String etiket,
    required String ipucu,
    required IconData ikon,
    int maxSatir = 1,
    TextInputType klavyeTipi = TextInputType.text,
    String? Function(String?)? dogrulama,
  }) {
    return TextFormField(
      controller: kontrolcu,
      maxLines: maxSatir,
      keyboardType: klavyeTipi,
      validator: dogrulama,
      decoration: InputDecoration(
        labelText: etiket,
        hintText: ipucu,
        prefixIcon: Icon(ikon, color: Colors.green.shade600),
        filled: true,
        fillColor: Colors.grey.shade50,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.green.shade600, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.red, width: 1),
        ),
      ),
    );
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

  Widget Kategoridropdown() {
    return DropdownButtonFormField<String>(
      value: seciliKategori,
      decoration: InputDecoration(
        labelText: 'Kategori',
        prefixIcon: Icon(Icons.category, color: Colors.green.shade600),
        filled: true,
        fillColor: Colors.grey.shade50,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.green.shade600, width: 2),
        ),
      ),
      hint: const Text('Bir kategori seçin'),
      items: kategoriSecenekleri.map((String kategori) {
        return DropdownMenuItem<String>(
          value: kategori,
          child: Row(
            children: [
              Icon(
                Kategoriikonunugetir(kategori),
                size: 20,
                color: Colors.green.shade600,
              ),
              const SizedBox(width: 10),
              Text(kategori),
            ],
          ),
        );
      }).toList(),
      onChanged: (String? yeniDeger) {
        setState(() {
          seciliKategori = yeniDeger;
        });
      },
      validator: (deger) {
        if (deger == null || deger.isEmpty) {
          return 'Lütfen bir kategori seçin';
        }
        return null;
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: Navigator.canPop(context) ? AppBar(
        title: const Text('Yeni Tarif Ekle'),
        backgroundColor: Colors.green.shade700,
        foregroundColor: Colors.white,
      ) : null,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: formAnahtari,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Resimsecici(),
              const SizedBox(height: 24),

              // Başlık alanı
              Formalani(
                kontrolcu: baslikKontrolcusu,
                etiket: 'Tarif Başlığı',
                ipucu: 'Örn: Avokadolu Tost',
                ikon: Icons.title,
                dogrulama: (deger) {
                  if (deger == null || deger.trim().isEmpty) {
                    return 'Başlık boş bırakılamaz';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Açıklama alanı
              Formalani(
                kontrolcu: aciklamaKontrolcusu,
                etiket: 'Tarif Açıklaması',
                ipucu: 'Tarifin hazırlanışını ve malzemelerini yazın',
                ikon: Icons.description,
                maxSatir: 5,
                dogrulama: (deger) {
                  if (deger == null || deger.trim().isEmpty) {
                    return 'Açıklama boş bırakılamaz';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              Formalani(
                kontrolcu: kaloriKontrolcusu,
                etiket: 'Kalori (kcal)',
                ipucu: 'Örn: 350',
                ikon: Icons.local_fire_department,
                klavyeTipi: TextInputType.number,
                dogrulama: (deger) {
                  if (deger == null || deger.trim().isEmpty) {
                    return 'Kalori boş bırakılamaz';
                  }
                  if (int.tryParse(deger.trim()) == null) {
                    return 'Geçerli bir sayı girin';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              Kategoridropdown(),
              const SizedBox(height: 32),

              yukleniyor
                  ? const Center(child: CircularProgressIndicator())
                  : CustomButton(
                      yazi: 'Tarifi Kaydet',
                      basildiginda: Tarifkaydet,
                      ikon: Icons.save,
                    ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}