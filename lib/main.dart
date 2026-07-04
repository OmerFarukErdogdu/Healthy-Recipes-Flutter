import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

// Servis importlari
import 'package:saglikli_yasam/servisler/sharedpreferencesservice.dart';

// Ekran importlari
import 'package:saglikli_yasam/ekranlar/anaekran.dart';
import 'package:saglikli_yasam/ekranlar/detayekrani.dart';
import 'package:saglikli_yasam/ekranlar/kategoriekrani.dart';
import 'package:saglikli_yasam/ekranlar/tarifgirisekrani.dart';
import 'package:saglikli_yasam/ekranlar/profilekrani.dart';

// Widget importlari
import 'package:saglikli_yasam/widgetlar/global/customappbar.dart';
import 'package:saglikli_yasam/widgetlar/global/custombottomnavbar.dart';
import 'package:saglikli_yasam/widgetlar/global/customappdrawer.dart';


Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Firebase baslatma
  await Firebase.initializeApp();

  // Supabase baslatma
  await Supabase.initialize(
    url: 'https://ikgyxtfcysetwmvxihhs.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImlrZ3l4dGZjeXNldHdtdnhpaGhzIiwicm9sZSI6ImFub24iLCJpYXQiOjE3ODA5MTg2MDEsImV4cCI6MjA5NjQ5NDYwMX0.xdyyYjuD24LLUWIPY1_eTqlI11Q3wpqL9jVNgzBMrJI',
  );

  runApp(const SaglikliYasam());
}

// Ana uygulama widget
class SaglikliYasam extends StatefulWidget {
  const SaglikliYasam({super.key});

  @override
  State<SaglikliYasam> createState() => SaglikliYasamState();
}

class SaglikliYasamState extends State<SaglikliYasam> {
  // Tema durumu degiskeni
  bool temaDurumu = false;

  @override
  void initState() {
    super.initState();
    Temayukle();
  }

  // SharedPreferences dan tema bilgisini yukle
  void Temayukle() async {
    bool kaydedilenTema = await SharedPreferencesService.Temagetir();
    setState(() {
      temaDurumu = kaydedilenTema;
    });
  }

  // Tema degistirme fonksiyonu - callback olarak alt widgetlara gonderilir
  void Temadegistir(bool yeniDeger) async {
    await SharedPreferencesService.Temakaydet(yeniDeger);
    setState(() {
      temaDurumu = yeniDeger;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sağlıklı Yaşam',
      debugShowCheckedModeBanner: false,

      // Tema ayarlari
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF4CAF50),
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF4CAF50),
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      themeMode: temaDurumu ? ThemeMode.dark : ThemeMode.light,

      // Baslangic rotasi
      initialRoute: '/',

      // Named Routes tanimlamalari
      routes: {
        '/': (context) => AnaSayfaYapisi(
              temaDurumu: temaDurumu,
              temaDegistir: Temadegistir,
            ),
        '/detay': (context) => const DetayEkrani(),
        '/kategori': (context) => const KategoriEkrani(),
        '/tarifgirisi': (context) => const TarifGirisEkrani(),
      },
    );
  }
}

// Ana sayfa yapisi - BottomNavBar ile sayfa gecisi
class AnaSayfaYapisi extends StatefulWidget {
  final bool temaDurumu;
  final Function(bool) temaDegistir;

  const AnaSayfaYapisi({
    super.key,
    required this.temaDurumu,
    required this.temaDegistir,
  });

  @override
  State<AnaSayfaYapisi> createState() => AnaSayfaYapisiState();
}

class AnaSayfaYapisiState extends State<AnaSayfaYapisi> {
  // Secili sekme indeksi
  int seciliIndeks = 0;

  @override
  Widget build(BuildContext context) {
    // Sayfa listesi
    final List<Widget> sayfalar = [
      const AnaEkran(),
      const KategoriEkrani(),
      const TarifGirisEkrani(),
      const ProfilEkrani(),
    ];

    // Sayfa basliklari
    final List<String> basliklar = [
      'Sağlıklı Yemek Tarifleri',
      'Kategoriler',
      'Tarif Ekle',
      'Profil',
    ];

    return Scaffold(
      // Üst bar
      appBar: CustomAppBar(baslik: basliklar[seciliIndeks]),

      // Yan menu
      drawer: CustomAppDrawer(
        temaDurumu: widget.temaDurumu,
        temaDegistir: widget.temaDegistir,
      ),

      // Sayfa icerigi
      body: sayfalar[seciliIndeks],

      // Alt navigasyon -
      bottomNavigationBar: CustomBottomNavBar(
        seciliIndeks: seciliIndeks,
        sekmeDegistir: (indeks) {
          setState(() {
            seciliIndeks = indeks;
          });
        },
      ),
    );
  }
}