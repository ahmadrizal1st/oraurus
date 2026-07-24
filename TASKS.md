# Task Breakdown: Oraurus — Aplikasi Anti-Distraksi

**Berdasarkan:** PRD-Oraurus v0.3
**Tujuan dokumen:** Memecah PRD jadi task-task kecil yang bisa langsung dikerjakan/di-assign, dikelompokkan per fase.

---

## Fase 0 — Setup & Foundation

### 0.1 Project Setup
- [ ] Init project Flutter (`flutter create oraurus`)
- [ ] Setup struktur folder feature-first (`lib/features/`, `lib/core/`)
- [ ] Setup Riverpod sebagai state management
- [ ] Setup go_router untuk navigation
- [ ] Setup freezed + json_serializable + build_runner
- [ ] Setup linter (`flutter_lints`) & `flutter analyze` config
- [ ] Setup GitHub repo + branch strategy (main/develop)
- [ ] Setup CI (GitHub Actions): `flutter analyze` + `flutter test` tiap PR

### 0.2 Akun & Registrasi Developer
- [ ] Daftar Apple Developer Program ($99/tahun)
- [ ] Daftar Google Play Console ($25 sekali bayar)
- [ ] Setup App ID (iOS) & Package Name (Android) untuk Oraurus
- [ ] Setup App Group (iOS) untuk shared storage antara app & extension

### 0.3 Entitlement iOS (mulai paling awal — bottleneck terbesar)
- [ ] Submit request **Family Controls (Distribution) Entitlement** untuk main app
- [ ] Submit request entitlement terpisah untuk tiap extension (DeviceActivityMonitor, ShieldConfiguration, ShieldAction)
- [ ] Siapkan dokumentasi use case (deskripsi jelas: productivity/focus app, bukan enterprise/parental)
- [ ] Setup tracking manual status approval (karena Apple tidak beri notifikasi otomatis)

---

## Fase 1 — Blocking Engine (Core Native)

### 1.1 iOS — Screen Time API
- [ ] Buat target extension `DeviceActivityMonitorExtension`
- [ ] Buat target extension `ShieldConfigurationExtension`
- [ ] Buat target extension `ShieldActionExtension`
- [ ] Implementasi `FamilyActivityPicker` untuk pilih app/kategori yang diblokir
- [ ] Implementasi `ManagedSettingsStore` untuk apply shield
- [ ] Implementasi `DeviceActivitySchedule` untuk sesi terjadwal
- [ ] Setup shared `UserDefaults` (App Group) untuk sinkronisasi data app ↔ extension
- [ ] Testing manual di device fisik (development mode)
- [ ] Testing di TestFlight setelah entitlement production disetujui

### 1.2 Android — Blocking (UsageStats + Overlay)
- [ ] Implementasi permission request `PACKAGE_USAGE_STATS`
- [ ] Implementasi `UsageStatsManager` untuk deteksi app foreground real-time
- [ ] Implementasi permission `SYSTEM_ALERT_WINDOW` untuk overlay block screen
- [ ] Buat overlay/block screen native (Kotlin) yang muncul saat app terblokir dibuka
- [ ] Implementasi foreground service dengan notifikasi persisten (hindari background service polos)
- [ ] Testing di berbagai OEM (Samsung, Xiaomi minimal) — cek battery manager tidak mematikan service
- [ ] Siapkan justifikasi tertulis untuk Permission Declaration Form (Play Console)

### 1.3 Platform Channel Bridge (Flutter ↔ Native)
- [ ] Desain interface `BlockingService` (abstraction layer di Dart)
- [ ] Implementasi `MethodChannel` iOS: start/stop session, get block list, apply shield
- [ ] Implementasi `MethodChannel` Android: start/stop session, get block list, apply overlay
- [ ] Unit test untuk abstraction layer (mock native call)

---

## Fase 2 — Fitur MVP (Flutter UI + Logic)

### 2.1 Custom Block List
- [ ] Screen: daftar app terinstall (ambil dari native) dengan toggle blokir
- [ ] Screen: tambah website manual ke block list
- [ ] Domain layer: model `BlockedItem` (freezed)
- [ ] Local storage block list (Hive/Sqflite)
- [ ] Sinkronisasi block list ke native blocking engine

### 2.2 Sesi Fokus + Timer
- [ ] Domain layer: model `FocusSession` (durasi, status, mode)
- [ ] Widget: timer countdown (custom duration)
- [ ] Widget: preset Pomodoro (fokus/istirahat siklus)
- [ ] Logic: start session → trigger native blocking
- [ ] Logic: session selesai → trigger native unblock + catat ke stats

### 2.3 Mode "Ora Peduli" (Strict Mode)
- [ ] Toggle strict mode saat mulai sesi
- [ ] UI: sembunyikan/nonaktifkan tombol "End Session" saat strict mode aktif
- [ ] Logic: cegah pembatalan sesi dari sisi native (bukan cuma UI)
- [ ] PIN/Password gate sebagai anti-cheat tambahan
- [ ] Edge case: apa yang terjadi kalau device restart di tengah sesi strict

### 2.4 Blokir Notifikasi
- [ ] Research batasan API notifikasi iOS (Focus Filter/Do Not Disturb API)
- [ ] Research batasan API notifikasi Android (Notification Listener Service)
- [ ] Implementasi suppress notifikasi dari app yang diblokir selama sesi aktif

### 2.5 Statistik Dasar
- [ ] Domain layer: model `SessionStats` (durasi, tanggal, completion status)
- [ ] Local storage riwayat sesi
- [ ] Screen: total waktu fokus harian/mingguan
- [ ] Screen: streak counter (hari berturut-turut)
- [ ] Logic kalkulasi streak & reset kalau ada hari terlewat

### 2.6 Fosil XP & Level Dino
- [ ] Domain layer: model `XPProgress` (poin, level saat ini)
- [ ] Logic: penambahan XP tiap sesi selesai
- [ ] Logic: mapping XP → level dino (telur → baby dino → T-Rex)
- [ ] Widget: progress bar evolusi dino
- [ ] Asset: ilustrasi tiap stage dino (lihat prompt logo/mascot)

### 2.7 PIN/Password Anti-Cheat
- [ ] Screen: setup PIN pertama kali
- [ ] Screen: input PIN untuk batalkan strict mode
- [ ] Local secure storage untuk PIN (flutter_secure_storage)

---

## Fase 3 — UI Screens (sesuai prompt desain yang sudah dibuat)

- [ ] Splash/Onboarding screen
- [ ] Home/Dashboard screen (mascot, tombol start session, block list, stats ringkas)
- [ ] Active Focus Session / Block screen (timer, mode indicator)
- [ ] Stats/Progress screen (XP bar, weekly chart, streak calendar)
- [ ] Profile screen (avatar dino, stats summary, settings, export/import)
- [ ] Settings screen (block list management, strict mode config, notifikasi)

---

## Fase 4 — Data Lokal & Export/Import

- [ ] Setup local database (Hive/Sqflite) untuk semua data (block list, stats, XP)
- [ ] Pastikan tidak ada dependency ke backend/cloud (full offline check)
- [ ] Implementasi export data ke file lokal (JSON)
- [ ] Implementasi import data dari file lokal
- [ ] Validasi & error handling saat import (file corrupt/format salah)

---

## Fase 5 — Testing

- [ ] Unit test domain layer (session, XP, stats logic)
- [ ] Widget test komponen kritikal (timer, block screen, strict mode UI)
- [ ] Manual testing blocking di device fisik iOS (berbagai versi iOS)
- [ ] Manual testing blocking di device fisik Android (Samsung, Xiaomi, stock Android)
- [ ] Testing skenario bypass (coba akali strict mode — pastikan tidak gampang ditembus)
- [ ] Testing battery/resource usage jangka panjang (24 jam+)
- [ ] Regression test tiap rilis OS baru (iOS/Android update)

---

## Fase 6 — Persiapan Rilis

### 6.1 Store Listing
- [ ] Tulis deskripsi app (App Store & Play Store)
- [ ] Siapkan screenshot store (pakai UI dari Fase 3)
- [ ] Siapkan app icon final (dari prompt logo)
- [ ] Isi Permission Declaration Form (Google Play) — justifikasi Usage Access, overlay, dll
- [ ] Isi Privacy Nutrition Label (App Store) — karena full offline, minim data collection

### 6.2 Monetisasi (tergantung keputusan open question)
- [ ] Finalisasi model monetisasi (freemium/berbayar/dll)
- [ ] Setup IAP/subscription di App Store Connect & Play Console (jika ada)
- [ ] Enroll Apple Small Business Program (komisi 15% bukan 30%, jika revenue <$1 juta/tahun)
- [ ] Enroll Google Play reduced fee program (otomatis 15% untuk $1 juta pertama)

### 6.3 Submission
- [ ] Submit ke TestFlight (internal testing dulu)
- [ ] Submit ke Google Play internal/closed testing
- [ ] Submit review App Store (perhatikan waktu review 24-72 jam + kemungkinan reject)
- [ ] Submit review Google Play
- [ ] Rilis publik

---

## Open Items (butuh keputusan sebelum sebagian task di atas bisa mulai)

- [ ] Platform prioritas: Android dulu / iOS dulu / bersamaan?
- [ ] Model monetisasi final
- [ ] Apakah strict mode butuh "escape hatch" darurat?
