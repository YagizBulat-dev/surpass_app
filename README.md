# Surpass — AI Fitness, Nutrition & Tracking

Surpass, yapay zeka koçlu bir Flutter fitness, beslenme ve takip uygulamasıdır. Antrenman kaydı, öğün/makro takibi, kamerayla yemek tarama, su tüketimi, vücut analitiği ve sohbet tabanlı AI koç (OpenRouter) özelliklerini tek uygulamada birleştirir. Veriler Firebase Authentication + Cloud Firestore'da tutulur; günlük istatistikler cihazda Hive ile önbelleğe alınır. Arayüz İngilizce ve Türkçe'dir.

## Özellikler

- **Kimlik doğrulama:** E-posta/şifre ile giriş ve kayıt; oturum durumuna göre otomatik yönlendirme (`go_router` redirect).
- **Dashboard:** Günlük kalori halkası, makro barları, seri (streak) rozeti, su tüketimi hızlı ekleme ve antrenman özeti.
- **Antrenman:** Hazır egzersiz kütüphanesinden antrenman ekleme, set kutucuklarıyla aktif antrenman takibi ve dinlenme sayacı, egzersiz detayları, haftalık rutin/şablonlar ve beceri ağacı (skill tree).
- **Beslenme:** Öğün ve makro takibi, `camera` ile yemek fotoğrafı tarama ve AI ile besin analizi, öğün detay ekranı.
- **AI Koç:** OpenRouter üzerinden akışlı (streaming) sohbet ve antrenman planı üretimi; sohbet oturumları Firestore'da kullanıcıya göre saklanır. İsteklerde hız sınırlama ve 5 denemeye kadar geri çekilmeli yeniden deneme vardır.
- **Insights:** Haftalık `fl_chart` grafikleri ve vücut analitiği ekranı.
- **Su takibi:** Hızlı ekleme butonları ve halka göstergesi.
- **Profil:** Ölçüm (measurement) ekranı, atlet profili, biyometrik ve antrenman profili düzenleme.
- **Ayarlar:** Tema, dil (tr/en), gizlilik politikası, yardım ve hakkında ekranları.
- **Yerelleştirme:** `flutter_localizations` + ARB dosyaları (`lib/l10n`) ile Türkçe/İngilizce.
- **Çevrimdışı önbellek:** Hive kutuları: günlük istatistik, ölçüm, antrenman, beslenme, insights, su tüketimi.

## Ekranlar ve Rotalar

| Ekran | Dosya | Rota |
|---|---|---|
| Giriş / Kayıt | `auth/presentation/login_screen.dart`, `signup_screen.dart` | `/login`, `/signup` |
| Dashboard | `dashboard/presentation/dashboard_screen.dart` | `/dashboard` |
| Antrenman merkezi | `workout/presentation/workout_hub_screen.dart` | `/workout` |
| Aktif antrenman | `workout/presentation/active_workout_screen.dart` | `/workout/active` |
| Antrenman ekle | `workout/presentation/add_workout_screen.dart` | `/workout/add` |
| Egzersiz detayı | `workout/presentation/exercise_detail_screen.dart` | `/workout/exercise/:id` |
| Beceri ağacı | `workout/presentation/skill_tree_screen.dart` | `/skill-tree`, `/skill-tree/:skillId` |
| Beslenme | `nutrition/presentation/nutrition_screen.dart` | `/nutrition` |
| Yemek tarayıcı | `nutrition/presentation/food_scanner_screen.dart` | `/nutrition/scan` |
| Öğün detayı | `nutrition/presentation/meal_detail_screen.dart` | `/nutrition/meal-detail` |
| Insights | `insights/presentation/insights_screen.dart` | `/insights` |
| Vücut analitiği | `insights/presentation/body_analytics_screen.dart` | `/body-analytics` |
| AI Koç sohbeti | `ai_coach/presentation/ai_coach_chat_screen.dart` | `/ai-coach` |
| Sosyal | `social/presentation/social_screen.dart` | `/social` |
| Profil | `profile/presentation/profile_screen.dart` | `/profile` |
| Atlet profili | `profile/presentation/athlete_profile_screen.dart` | `/athlete-profile` |
| Ölçüm | `profile/presentation/measurement_screen.dart` | `/measurement` |
| Ayarlar | `settings/presentation/settings_screen.dart` | `/settings` |
| Gizlilik / Yardım / Hakkında | `settings/presentation/privacy_policy_screen.dart`, `help_support_screen.dart`, `about_app_screen.dart` | `/privacy-policy`, `/help-support`, `/about-app` |
| Onboarding (biyometrik, antrenman profili, hedefler) | `onboarding/presentation/*` | `/onboarding/biometrics` → `/onboarding/training-profile` → `/onboarding/unlock-goals` (düzenleme rotaları: `/edit-biometrics`, `/edit-training-profile`) |

## Mimari

```
lib/
├── main.dart                 # Firebase + Hive + SecureStorage başlatma, ProviderScope
├── firebase_options.dart     # FlutterFire yapılandırması
├── core/                     # config, sabitler, tema, Dio istemcisi, router, güvenli depolama, Hive
├── features/<feature>/       # controllers (Riverpod), data, presentation (ekranlar/widget'lar)
├── shared/                   # freezed modeller ve ortak widget'lar
└── l10n/                     # app_en.arb, app_tr.arb ve üretilen localizasyon sınıfları
```

- **Durum yönetimi:** `flutter_riverpod` (`Provider`, `StateNotifier`, `FutureProvider`).
- **Yönlendirme:** `go_router`, `FirebaseAuth.authStateChanges()` ile oturum yenileme.
- **Modeller:** `freezed` + `json_serializable` (üretilen `.freezed.dart` / `.g.dart` dosyaları repoda).
- **Kalıcılık:** Firebase Auth + Cloud Firestore (kullanıcıya özel alt koleksiyonlar), cihazda Hive kutuları ve `flutter_secure_storage` (dil gibi tercihler).
- **Güvenlik kuralları:** `firestore.rules` — tüm kullanıcı verileri `request.auth.uid == uid` ile izole edilir; `usernames` kayıt defteri istemciden yazılamaz.

### Önemli bağımlılıklar

| Paket | Sürüm | Kullanım |
|---|---|---|
| `flutter_riverpod` | ^2.4.9 | Durum yönetimi |
| `go_router` | ^13.0.1 | Rotalama |
| `firebase_core`, `firebase_auth`, `cloud_firestore` | ^4.12.1 / ^6.5.6 / ^6.6.4 | Kimlik ve veri |
| `hive`, `hive_flutter` | ^2.2.3 / ^1.1.0 | Çevrimdışı önbellek |
| `flutter_secure_storage` | ^9.0.0 | Güvenli tercih saklama |
| `dio` | ^5.4.0 | HTTP istemcisi |
| `fl_chart` | ^0.66.0 | Grafikler |
| `camera`, `image_picker` | ^0.10.5 / ^1.2.3 | Yemek tarama |
| `gpt_markdown`, `llm_json_stream` | ^1.1.8 / ^1.0.0 | AI yanıt gösterimi/akışı |
| `freezed_annotation`, `json_annotation` | ^2.4.1 / ^4.8.1 | Model üretimi |
| `intl`, `google_fonts`, `percent_indicator`, `uuid`, `url_launcher` | — | Yardımcılar/UI |

## Kurulum ve Çalıştırma

Gereksinimler: Flutter SDK (Dart `^3.12.2`), Android Studio / Xcode ve Firebase projesi.

```bash
flutter pub get
```

AI Koç için OpenRouter anahtarı derleme sırasında tanımlanır:

```bash
flutter run --dart-define=OPENROUTER_API_KEY=sk-or-...
```

İsteğe bağlı derleme değişkenleri (`lib/core/config/env.dart`):

| Değişken | Varsayılan | Açıklama |
|---|---|---|
| `OPENROUTER_API_KEY` | (boş) | AI Koç isteklerinin yetkilendirmesi (`openrouter/free` modeli kullanılır) |
| `API_BASE_URL` | `https://api.surpass.fitness/v1` | Dio tabanlı `SecureHttpClient` taban adresi |
| `GOOGLE_CLIENT_ID` / `APPLE_CLIENT_ID` | (boş) | Sosyal giriş yapılandırması |

### Firebase

- Bu repoda `lib/firebase_options.dart` ve `android/app/google-services.json` mevcut; yeni bir Firebase projesi için `flutterfire configure` çalıştırın.
- Güvenlik kurallarını dağıtmak için: `firebase deploy --only firestore:rules`
- Repoda Cloud Functions yoktur.

### Test

```bash
flutter analyze
flutter test
```

Birim testleri: `test/body_composition_calculator_test.dart` (US Navy vücut yağı, sınıflandırma, yağ/yavan kütle, Mifflin-St Jeor TDEE), `test/met_calculator_test.dart` (MET kalori hesabı, 50–1200 kcal kırpma, zorluk etiketleri) ve `test/validators_test.dart` (e-posta, şifre, onay, kullanıcı adı, zorunlu alan ve sayı aralığı doğrulayıcıları).

## Bilinen Eksikler / Notlar

- **AI anahtarı istemcide:** `OPENROUTER_API_KEY` istemci derlemesine gömülür; üretimde Cloud Functions proxy (bkz. BillFlow) veya benzeri bir sunucu tarafı kullanılmalıdır.
- **Onboarding akışı:** Giriş (normal veya dev) sonrası `UserModel.isProfileCompleted` (dev girişte `onboarding_complete` yerel bayrağı) `false` ise kullanıcı `/onboarding/biometrics` → `/onboarding/training-profile` → `/onboarding/unlock-goals` akışına yönlendirilir; hedefler ekranı `isProfileCompleted: true` yazıp `/ai-coach?fromOnboarding=true` ekranına geçer. Giriş yapmış kullanıcı `/login` veya `/signup`'a gelirse profili tamamlandıysa `/dashboard`'a, değilse onboarding'e yönlendirilir. Onboarding geri düğmeleri geri gidilecek rota yoksa önceki adıma (ilk adımda çıkış yapıp `/login`'e) döner.
- **`API_BASE_URL`:** varsayılan `api.surpass.fitness` adresine ait backend kodu bu repoda değildir.
- **Statik analiz:** `flutter analyze` sıfır hata ile tamamlanır; ancak repoda önceden var olan kullanılmayan import/alan uyarıları ve `flutter/material` yerine `material_ui` önerileri (Flutter 3.47+) bilgi düzeyinde raporlanır.
