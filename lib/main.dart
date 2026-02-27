import 'package:flutter/material.dart';

void main() {
  runApp(const BenimUygulamam());
}

// 1. Ürün verilerimizi tutacak basit bir model sınıfı
class Urun {
  final String isim;
  final double fiyat;
  final IconData ikon;

  Urun({required this.isim, required this.fiyat, required this.ikon});
}

class BenimUygulamam extends StatelessWidget {
  const BenimUygulamam({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter GridView Örneği',
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        scaffoldBackgroundColor: Colors.grey[100],
      ),
      home: const UrunVitriniSayfasi(),
    );
  }
}

class UrunVitriniSayfasi extends StatelessWidget {
  const UrunVitriniSayfasi({super.key});

  @override
  Widget build(BuildContext context) {
    // 2. İnternetten geliyormuş gibi sahte (mock) ürün listesi oluşturuyoruz
    final List<Urun> urunler = [
      Urun(isim: 'Akıllı Telefon', fiyat: 15000.0, ikon: Icons.smartphone),
      Urun(isim: 'Dizüstü Bilgisayar', fiyat: 35000.0, ikon: Icons.laptop),
      Urun(isim: 'Kablosuz Kulaklık', fiyat: 1200.0, ikon: Icons.headphones),
      Urun(isim: 'Akıllı Saat', fiyat: 3000.0, ikon: Icons.watch),
      Urun(isim: 'Fotoğraf Makinesi', fiyat: 22000.0, ikon: Icons.camera_alt),
      Urun(isim: 'Oyun Konsolu', fiyat: 18000.0, ikon: Icons.videogame_asset),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Teknoloji Mağazası'),
        centerTitle: true,
      ),
      // 3. GridView'un etrafına biraz boşluk (padding) ekliyoruz
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: GridView.builder(
          itemCount: urunler.length, // Toplam ürün sayısı
          // 4. Izgara yapısının kurallarını belirliyoruz
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, // Ekranda yan yana 2 ürün olacak
            crossAxisSpacing: 12.0, // Sütunlar arası boşluk
            mainAxisSpacing: 12.0, // Satırlar arası boşluk
            childAspectRatio: 0.8, // Kartların en/boy oranı (Dikdörtgen görünüm)
          ),
          // 5. Her bir öğenin ekranda nasıl görüneceğini çiziyoruz
          itemBuilder: (context, index) {
            final urun = urunler[index];
            
            return Card(
              elevation: 4, // Karta hafif bir gölge veriyoruz
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15), // Köşeleri yuvarlatıyoruz
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Ürün İkonu
                  Icon(urun.ikon, size: 60, color: Colors.indigo),
                  const SizedBox(height: 15),
                  
                  // Ürün İsmi
                  Text(
                    urun.isim,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  
                  // Ürün Fiyatı
                  Text(
                    '${urun.fiyat} TL',
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.green,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}