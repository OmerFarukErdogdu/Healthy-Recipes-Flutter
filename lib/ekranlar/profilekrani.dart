import 'package:flutter/material.dart';
import 'package:saglikli_yasam/servisler/sqliteservice.dart';
import 'package:saglikli_yasam/modeller/kullanicimodeli.dart';
import 'package:saglikli_yasam/widgetlar/components/custombutton.dart';

class ProfilEkrani extends StatefulWidget {
  const ProfilEkrani({super.key});

  @override
  ProfilEkraniState createState() => ProfilEkraniState();
}

class ProfilEkraniState extends State<ProfilEkrani> {
  final adKontrolcusu = TextEditingController();
  final soyadKontrolcusu = TextEditingController();
  final epostaKontrolcusu = TextEditingController();
  final fotoUrlKontrolcusu = TextEditingController();

  final sqliteService = SqliteService.instance;
  bool yukleniyor = true;

  @override
  void initState() {
    super.initState();
    Bilgilerigetir();
  }

  Future<void> Bilgilerigetir() async {
    final profil = await sqliteService.Kullanicigetir();
    if (profil != null) {
      setState(() {
        adKontrolcusu.text = profil.ad;
        soyadKontrolcusu.text = profil.soyad;
        epostaKontrolcusu.text = profil.eposta;
        fotoUrlKontrolcusu.text = profil.fotografUrl;
      });
    }
    setState(() {
      yukleniyor = false;
    });
  }

  Future<void> Profilikaydet() async {
    if (adKontrolcusu.text.isEmpty || epostaKontrolcusu.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Ad ve E-posta alanları zorunludur')),
      );
      return;
    }

    final yeniProfil = KullaniciModeli(
      id: 1, // Sadece 1 kullanıcı olacak
      ad: adKontrolcusu.text,
      soyad: soyadKontrolcusu.text,
      eposta: epostaKontrolcusu.text,
      fotografUrl: fotoUrlKontrolcusu.text,
    );

    await sqliteService.Kullaniciguncelle(yeniProfil);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Profil başarıyla kaydedildi! Sol menüde (Drawer) güncellenecektir.'),
          backgroundColor: Colors.green,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (yukleniyor) {
      return const Center(child: CircularProgressIndicator());
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Align(
            alignment: Alignment.center,
            child: ClipOval(
              child: fotoUrlKontrolcusu.text.isNotEmpty
                  ? Image.network(
                      fotoUrlKontrolcusu.text,
                      width: 100,
                      height: 100,
                      fit: BoxFit.cover,
                      alignment: const Alignment(0, -0.6), // Yüzü ortalamak için hafif yukarı kaydırır
                    )
                  : Container(
                      width: 100,
                      height: 100,
                      color: Colors.green.shade100,
                      child: const Icon(Icons.person, size: 50, color: Colors.green),
                    ),
            ),
          ),
          const SizedBox(height: 20),
          
          TextFormField(
            controller: adKontrolcusu,
            decoration: const InputDecoration(
              labelText: 'Ad',
              prefixIcon: Icon(Icons.person),
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          
          TextFormField(
            controller: soyadKontrolcusu,
            decoration: const InputDecoration(
              labelText: 'Soyad',
              prefixIcon: Icon(Icons.person_outline),
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          
          TextFormField(
            controller: epostaKontrolcusu,
            decoration: const InputDecoration(
              labelText: 'E-posta Adresi',
              prefixIcon: Icon(Icons.email),
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          
          TextFormField(
            controller: fotoUrlKontrolcusu,
            decoration: const InputDecoration(
              labelText: 'Profil Fotoğrafı URL (İsteğe bağlı)',
              prefixIcon: Icon(Icons.image),
              border: OutlineInputBorder(),
            ),
            onChanged: (deger) => setState(() {}), // Önizlemeyi güncellemek için
          ),
          const SizedBox(height: 30),
          
          CustomButton(
            yazi: 'Profili Kaydet',
            basildiginda: Profilikaydet,
            ikon: Icons.save,
          ),
        ],
      ),
    );
  }
}