```markdown
# 📱 Flutter GridView: E-Ticaret Vitrini Örneği

![Flutter](https://img.shields.io/badge/Flutter-%2302569B.svg?style=for-the-badge&logo=Flutter&logoColor=white)
![Dart](https://img.shields.io/badge/dart-%230175C2.svg?style=for-the-badge&logo=dart&logoColor=white)

Bu proje, Flutter'da listeleri ve ızgara (grid) tasarımlarını yönetmek için kullanılan `GridView` widget'ının temellerini ve en iyi pratiklerini göstermek amacıyla hazırlanmış eğitici bir uygulamadır. 

Özellikle büyük veri listelerinde yüksek performans sağlayan **`GridView.builder`** yapısı kullanılarak, modern bir e-ticaret ürün vitrini arayüzü tasarlanmıştır.

## ✨ Özellikler

* **Dinamik Veri Listeleme:** `GridView.builder` sayesinde sadece ekranda görünen öğeler render edilerek bellek (RAM) optimizasyonu sağlanmıştır.
* **Özelleştirilebilir Izgara Yapısı:** `SliverGridDelegateWithFixedCrossAxisCount` kullanılarak sütun sayıları ve öğe oranları (aspect ratio) ayarlanmıştır.
* **Modern Kullanıcı Arayüzü (UI):** `Card` widget'ı, gölgelendirmeler (elevation) ve yuvarlatılmış köşeler kullanılarak şık bir ürün kartı tasarımı elde edilmiştir.
* **Mock Data (Sahte Veri) Kullanımı:** Gerçek bir API entegrasyonuna hazırlık olarak, veriler bir Model (`Urun` sınıfı) üzerinden çekilmektedir.

## 🚀 Başlangıç

Bu projeyi kendi bilgisayarınızda çalıştırmak için aşağıdaki adımları izleyebilirsiniz.

### Gereksinimler
* Flutter SDK (Güncel sürüm önerilir)
* Dart SDK
* Android Studio, VS Code veya tercih ettiğiniz herhangi bir IDE

### Kurulum

1. Repoyu bilgisayarınıza klonlayın:
   ```bash
   git clone [https://github.com/kullaniciadiniz/flutter-gridview-ornek.git](https://github.com/kullaniciadiniz/flutter-gridview-ornek.git)

```

2. Proje dizinine gidin:
```bash
cd flutter-gridview-ornek

```


3. Gerekli paketleri indirin:
```bash
flutter pub get

```


4. Uygulamayı çalıştırın:
```bash
flutter run

```



## 🧩 Temel Kod Yapısı

Projenin kalbi olan `GridView.builder` kullanımı aşağıdaki gibidir:

```dart
GridView.builder(
  itemCount: urunler.length, 
  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
    crossAxisCount: 2, // Yan yana 2 ürün
    childAspectRatio: 0.8, // Kart en/boy oranı
  ),
  itemBuilder: (context, index) {
    // Ürün kartı tasarımı burada döndürülür
  },
)

```

## 📸 Ekran Görüntüsü

*(Buraya uygulamanızın çalıştığı bir ekran görüntüsü veya GIF ekleyebilirsiniz: `![Uygulama Ekranı](ekran_goruntusu_linki.png)`)*

## 📄 Lisans

Bu proje MIT Lisansı ile lisanslanmıştır. Dilediğiniz gibi kullanabilir ve geliştirebilirsiniz.

```

---


```