# Banking & Payment Mobile App - Mülakat Projesi

Flutter ile geliştirilmiş, Firebase entegrasyonlu modern bankacılık ve ödeme uygulaması.

Geliştirici: İsmail Selim Garip  
Teknoloji: Flutter + Firebase  
Tamamlanma: %100   
Tarih: 6 Ekim 2025

## 📱 Tamamlanan Görevler

### 1. Ana Sayfa (Home Screen)
- ✅ Hoş geldin mesajı: "Hello Ahmet" (Firebase'den çekiliyor)
- ✅ Bakiye kartı: $12,670.90 gösterimi
- ✅ Mavi gradient background
- ✅ Coin görseli sağ üstte (katmanlı tasarım)
- ✅ Mor gradient + butonu sol altta
- ✅ Action Buttons: Receive, Send, Swap (horizontal scroll, 160x160 kare)
- ✅ Top Movers: BTC ($21.58), CTM ($66.25) mini chart ile
- ✅ Bildirim ikonu

### 2. Cüzdan Sayfası (Wallet Screen)
- ✅ Wallet balance kartı: $36,850.00
- ✅ Aylık maaş kartı: $12,500 (yearly: $300,000)
- ✅ Recent transfers: Profil avatarları (horizontal scroll)
- ✅ Monthly subscription: Cengiz, -$18.75

### 3. Para Transfer Sayfası (Balance Screen)
- ✅ İstatistik kartı: "14% more money" mesajı
- ✅ New Balance input: Miktar girişi + Add butonu
- ✅ Kart seçimi:
   - Salary Card: $5,600
   - Family Card: $2,850
- ✅ Add New Balance butonu: Firebase'e veri yazma

### 4. Profil Sayfası (Profile Screen) - EKSTRA
- ✅ Animasyonlu header: 3 renkli gradient (mavi → mor)
- ✅ Dekoratif arka plan daireleri
- ✅ Profil avatarı (baş harf gösterimi)
- ✅ Settings ikonu
- ✅ Stats Row: 3 istatistik kartı
   - Balance: $12,670
   - Profit: +14%
   - Transfers: 24
- ✅ Menu Items: 7 ayar seçeneği
   - Personal Information
   - Payment Methods
   - Notifications
   - Security & Privacy
   - Help & Support
   - About
   - Logout (dialog ile)
- ✅ Animasyonlar:
   - Fade in animation
   - Slide animation
   - Staggered menu items (teker teker beliriyor)
   - Hero animation (profil fotoğrafı)

## 🏗️ Proje Yapısı
lib/
├── core/
│   ├── constants/
│   │   └── app_colors.dart          # Renk sabitleri
│   └── widgets/
│       └── bottom_nav_bar.dart      # Alt navigasyon barı
│
├── models/
│   └── user_model.dart              # Firebase user model
│
├── services/
│   └── firebase_service.dart        # Firestore CRUD işlemleri
│
├── screens/
│   ├── home/
│   │   ├── home_screen.dart         # Ana sayfa
│   │   └── widgets/                 # Ana sayfa widget'ları (3 adet)
│   │
│   ├── wallet/
│   │   ├── wallet_screen.dart       # Cüzdan sayfası
│   │   └── widgets/                 # Cüzdan widget'ları (3 adet)
│   │
│   ├── transfer/
│   │   ├── transfer_screen.dart     # Transfer sayfası
│   │   └── widgets/                 # Transfer widget'ları (3 adet)
│   │
│   └── profile/
│       ├── profile_screen.dart      # Profil sayfası (YENİ)
│       └── widgets/                 # Profil widget'ları (3 adet)
│
└── main.dart                        # Ana dosya + routing

Toplam: 21 Dart dosyası

## 🔥 Firebase Kullanımı

### Okunan Veriler
- Collection: `users`
- Document ID: `WorptT2qE6rhUmxUdEgk`
- Yöntem: Real-time stream ile tüm veriler çekiliyor

### Yazılan Veriler
- Collection: `new_balances` (yeni oluşturuldu)
- Veri yapısı:
   - `amount`: Transfer miktarı
   - `user_id`: Kullanıcı ID
   - `timestamp`: İşlem zamanı

⚠️ ÖNEMLİ: Firebase Rules Ayarı

`new_balances` collection'ına yazma izni verilmesi gerekiyor:
service cloud.firestore {
  match /databases/{database}/documents {
    match /new_balances/{docId} {
      allow read, write: if true;  // Geliştirme amaçlı, üretimde kısıtlanmalı
    }
  }
}

match /new_balances/{docId} {
  allow read, write: if true;
}

🎨 Tasarım Özellikleri

Renkler

Primary: #4C5FFF (mavi)
Purple Palette: #9B6BB4, #6B5B95, #B4A0D0
Background: #F5F6FA

UI Detayları

✨ Gradient backgrounds
🎭 Shadow effects
🖼️ Katmanlı görseller (layered images)
↔️ Horizontal scroll listeler
📊 Custom paint chart çizimleri
🔲 Border radius: 20-35px
🎬 Animasyonlar (profil sayfası)

✨ Ekstra Özellikler

✅ Bottom navigation (4 tab)
✅ Real-time Firebase stream
✅ Error handling ve loading states
✅ Success/error snackbar'lar
✅ Number input validation
✅ Image placeholder fallback
✅ Card number masking (**** **** 1245)
✅ Responsive layout
✅ Clean code architecture
✅ Profil sayfası animasyonları
✅ Staggered animations
✅ Hero transitions
✅ Logout dialog

📦 Kullanılan Paketler
name: banking_payment_app
description: A modern banking and payment app built with Flutter and Firebase.
version: 1.0.0+1
environment:
  sdk: ">=2.18.0 <3.0.0"
  flutter:
    sdk: flutter
  firebase_core: ^3.6.0
  firebase_auth: ^5.3.1
  cloud_firestore: ^5.4.3
  firebase_storage: ^12.3.2




📊 Sonuç

Tamamlanma %100İstenmeyen EkstraProfil sayfası (animasyonlu, modern tasarım)BeklenenFirebase Rules'da new_balances collection'ına yazma izni verilmesi

📝 Teknik Notlar

State management kullanılmadı (setState ile yönetildi)
Mimari: Clean code architecture + widget yapısı
Firebase: Real-time stream ile veri dinleme
Assets: ErrorBuilder ile placeholder desteği
Animasyonlar: Staggered ve hero transitions

👨‍💻 Geliştirici
İsmail Selim Garip

[LinkedIn](https://www.linkedin.com/in/ismailselimgarip)
[GitHub](https://github.com/ismailselimm)
Telefon numarası: +90 541 966 34 94
E-posta: ismailselimgarip@gmail.com
[Portfolio](https://ismailselimgarip.com)

