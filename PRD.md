# PRD: Oraurus — Aplikasi Anti-Distraksi

**Versi:** 0.3 (Draft)
**Tanggal:** 23 Juli 2026
**Nama Produk:** Oraurus (dari "ora peduli" — Bahasa Jawa — + "dinosaurus")

---

## 1. Latar Belakang & Masalah

Distraksi digital (media sosial, notifikasi, aplikasi hiburan) adalah salah satu penghambat utama produktivitas dan fokus, baik untuk pekerja, pelajar, maupun mahasiswa. Aplikasi blocker yang ada saat ini seringkali:
- Mudah di-*bypass* (tinggal uninstall atau matikan)
- Tidak punya elemen motivasi/gamifikasi sehingga penggunanya cepat bosan/berhenti pakai
- Pengalaman terlalu kaku, tidak fun

**Oraurus** hadir sebagai aplikasi pemblokir distraksi dengan pendekatan "ora peduli" — begitu mode aktif, notifikasi dan godaan dari luar diabaikan total — dipadukan dengan elemen gamifikasi bertema dinosaurus agar pengguna termotivasi menjaga konsistensi fokus.

## 2. Tujuan Produk

- Membantu pengguna membatasi akses ke aplikasi/website yang mengganggu selama periode waktu tertentu
- Meningkatkan durasi & konsistensi waktu fokus pengguna harian/mingguan
- Membuat proses membangun kebiasaan fokus terasa menyenangkan lewat gamifikasi

## 3. Target Pengguna

| Persona | Kebutuhan |
|---|---|
| Mahasiswa/pelajar | Fokus belajar, mengurangi scroll media sosial saat mengerjakan tugas |
| Pekerja remote/knowledge worker | Deep work tanpa gangguan chat/notifikasi |
| Pengguna umum yang ingin digital detox | Mengurangi screen time berlebih |

## 4. Ruang Lingkup

### In Scope (V1 / MVP)
- Blocking aplikasi & website custom
- Sesi fokus dengan timer (termasuk pola Pomodoro)
- Mode "Ora Peduli" (strict mode, tidak bisa di-skip)
- Blokir notifikasi saat sesi aktif
- Statistik dasar (waktu fokus harian/mingguan)
- Sistem poin/XP sederhana ("Fosil XP") + level dino

### Out of Scope (V1)
- Fitur sosial/leaderboard antar pengguna
- Sinkronisasi cloud / sync multi-device (backup dilakukan manual via export/import file, bukan cloud)
- AI-based distraction detection
- Web dashboard terpisah (fokus di mobile app dulu)

## 5. Fitur & Requirement

### 5.1 MVP (Rilis Pertama)

| # | Fitur | Deskripsi | Prioritas |
|---|---|---|---|
| 1 | Custom Block List | User pilih app/website yang ingin diblokir | Must |
| 2 | Sesi Fokus + Timer | Timer durasi bebas + preset Pomodoro (fokus/istirahat) | Must |
| 3 | Mode Ora Peduli (Strict) | Saat aktif, blocker tidak bisa dimatikan sebelum waktu habis | Must |
| 4 | Blokir Notifikasi | Notifikasi dari app yang diblokir disembunyikan selama sesi | Must |
| 5 | Statistik Dasar | Total waktu fokus per hari/minggu, streak harian | Should |
| 6 | Fosil XP & Level Dino | Poin didapat tiap sesi selesai, naik level (telur → T-Rex) | Should |
| 7 | PIN/Password Anti-Cheat | Kunci sederhana agar tidak gampang membatalkan sesi | Should |

### 5.2 Fase Berikutnya (V2+)

| Fitur | Deskripsi |
|---|---|
| Preset Mode | "Deep Work", "Belajar", "Tidur", "Me Time" dengan konfigurasi berbeda |
| Jadwal Otomatis | Blocking terjadwal otomatis (misal jam kerja) |
| Buddy Lock | Teman memegang kunci untuk unlock sesi lebih awal |
| Badge/Achievement | Pencapaian tambahan di luar level dino |
| Laporan Refleksi Harian | Notifikasi ringkasan & insight aplikasi paling mengganggu |
| Export/Import Data | Backup & restore data (block list, statistik, XP) lewat file lokal, tanpa cloud |

## 6. User Stories (MVP)

- Sebagai pengguna, saya ingin memilih aplikasi mana saja yang diblokir, agar saya bisa fokus sesuai kebutuhan.
- Sebagai pengguna, saya ingin memulai sesi fokus dengan timer, agar saya punya batas waktu yang jelas.
- Sebagai pengguna, saya ingin mode strict yang tidak bisa saya batalkan sendiri, agar saya tidak tergoda menyerah di tengah sesi.
- Sebagai pengguna, saya ingin melihat statistik & streak saya, agar saya termotivasi menjaga konsistensi.
- Sebagai pengguna, saya ingin mendapat XP dan naik level dino, agar proses membangun kebiasaan terasa menyenangkan.

## 7. Metrik Keberhasilan (KPI)

- Rata-rata durasi sesi fokus per pengguna aktif per hari
- Retention rate (D7, D30)
- Streak rata-rata (berapa hari berturut-turut pengguna menyelesaikan minimal 1 sesi)
- Completion rate sesi (sesi yang selesai vs dibatalkan/di-bypass)

## 8. Kebutuhan Non-Fungsional

- Blocking harus tetap berjalan meski app di-*background*/HP dikunci
- Battery & resource usage rendah (blocker jalan terus-menerus)
- **Full offline** — semua fitur core (blocking, timer, statistik, XP) berjalan tanpa koneksi internet, tidak ada dependency ke backend/cloud
- Data pengguna (block list, statistik, XP) disimpan sepenuhnya di perangkat (on-device storage)
- Backup/restore data dilakukan lewat fitur **export/import** file lokal (bukan sinkronisasi cloud otomatis)

## 9. Risiko & Asumsi

### 9.1 Risiko Teknis — iOS (Family Controls Entitlement)

| Risiko | Detail | Mitigasi |
|---|---|---|
| Waktu approval tidak pasti & tanpa SLA | Berdasarkan laporan developer di forum resmi Apple (2026), waktu tunggu bervariasi liar — ada yang disetujui dalam ~3 minggu, ada yang menunggu **5+ bulan tanpa update status**. Apple Support sendiri mengaku tidak bisa memberi estimasi waktu | Submit request Family Controls (Distribution) **di hari pertama development**, bukan menjelang rilis. Anggap ini bisa jadi bottleneck rilis terbesar, bukan yang terkecil |
| Approval terpisah per-extension | Approval untuk main app **tidak otomatis** berlaku untuk extension (DeviceActivityMonitor, Shield Configuration, dll). Ada kasus nyata: main app sudah disetujui, tapi Shield Extension butuh approval terpisah 2+ minggu lagi, bahkan sempat ditolak dengan alasan "Enterprise use not approved" | Ajukan entitlement untuk **semua App ID** (main app + tiap extension) sekaligus di awal, jangan berurutan |
| Entitlement bisa "putus" saat app transfer | Kasus nyata: app dengan 500rb+ pengguna aktif kehilangan status entitlement approved setelah transfer kepemilikan akun developer, tanpa kejelasan proses ulang | Hindari transfer kepemilikan Apple Developer account setelah entitlement disetujui, kecuali benar-benar diperlukan |
| Rejection karena requirement dokumentasi | Reviewer Apple cek ketat apakah use case sesuai kategori "productivity/parental control" | Siapkan deskripsi use case yang jelas & konsisten dari awal submission |

### 9.2 Risiko Teknis — Android

| Risiko | Detail | Mitigasi |
|---|---|---|
| **Kebijakan baru AccessibilityService API (berlaku efektif 28 Januari 2026)** | Google Play kini membatasi ketat penggunaan penuh AccessibilityService — hanya app yang **inti fungsinya aksesibilitas** (screen reader, dll) boleh deklarasi `isAccessibilityTool`. App blocker/automation seperti Oraurus **berisiko ditolak** kalau bergantung pada AccessibilityService untuk auto-close/intercept app | **Desain ulang pendekatan blocking Android**: pakai `UsageStatsManager` (deteksi app di foreground) + overlay (`SYSTEM_ALERT_WINDOW`) untuk menampilkan block screen — ini tidak kena restriksi accessibility. Hindari ketergantungan pada AccessibilityService kecuali benar-benar tidak terhindarkan |
| Background service dimatikan OS/OEM | Doze Mode, App Standby Buckets, dan battery manager bawaan vendor (Samsung, Xiaomi, Huawei dilaporkan paling agresif) bisa mematikan background service blocker tanpa izin user, terutama di perangkat non-Pixel | Pakai `WorkManager`/foreground service dengan notifikasi persisten (bukan background service polos); uji di device fisik multi-vendor, bukan cuma emulator |
| Permintaan battery-optimization-exemption ditolak Play Store | Google Play punya kebijakan ketat soal permintaan "unrestricted battery"; sebagian besar request semacam ini ditolak saat review | Minimalkan justifikasi ke fitur inti saja, siapkan penjelasan tertulis yang jelas di Permission Declaration Form |
| Android 17 Advanced Protection Mode | Mode keamanan tinggi baru mem-blokir app non-aksesibilitas dari AccessibilityService API sepenuhnya saat aktif | Pastikan fallback blocking (UsageStats + overlay) tetap berfungsi walau AccessibilityService diblokir sistem |

### 9.3 Risiko Bisnis & Pasar

| Risiko | Detail | Mitigasi |
|---|---|---|
| Kompetisi sangat padat | Market fokus/blocker sudah ramai: Forest, Opal, Freedom, one sec, Jomo, ScreenZen, Unpluq, Focus Bear, Blok, Brick, Clearspace, Roots — masing-masing punya niche & basis user besar (Forest: 50 juta install) | Diferensiasi lewat gamifikasi tema dino + mode "Ora Peduli" (strict) sebagai positioning unik, bukan bersaing head-to-head di fitur dasar |
| Pola komplain umum di kompetitor (jadi ekspektasi user) | Review negatif kompetitor didominasi 2 pola: **blocker gampang di-bypass** (misal Opal pakai VPN yang tinggal dimatikan), dan **app berhenti berfungsi setelah update OS** | Pastikan strict mode benar-benar sulit di-bypass sejak awal; siapkan proses testing rutin tiap rilis iOS/Android baru |
| Pure-timer tanpa blocking asli dianggap lemah | Kompetitor seperti Forest dikritik karena "cuma timer visual", bukan blocker sungguhan — user gampang curang | Pastikan Oraurus punya blocking teknis asli (bukan cuma gamifikasi visual) sebagai pembeda dari Forest |
| Pengguna uninstall app untuk menghindari blocker | User frustrasi bisa langsung uninstall daripada menyelesaikan sesi | Tambahkan friction/konfirmasi sebelum uninstall, atau fitur buddy lock (V2) |
| Engagement gamifikasi tidak cukup menarik | Elemen XP/dino bisa terasa gimmick kalau tidak dieksekusi baik | Uji coba (user testing) elemen dino/XP sebelum rilis penuh |

## 10. Tech Stack & Arsitektur

### 10.1 Tech Stack

| Layer | Pilihan | Catatan |
|---|---|---|
| Framework | Flutter | Cross-platform (Android + iOS), satu codebase untuk UI |
| State Management | Riverpod | Type-safe, testable, tidak bergantung pada BuildContext |
| Navigation | go_router | Declarative routing, mendukung deep-link |
| Model Data | freezed + json_serializable | Immutable data class + serialisasi otomatis |
| Blocking iOS | Swift native (FamilyControls, ManagedSettings, DeviceActivity) | Wajib native, dipanggil lewat platform channel dari Flutter |
| Blocking Android | Kotlin native (UsageStatsManager + overlay `SYSTEM_ALERT_WINDOW`) | Dipanggil lewat platform channel dari Flutter — hindari AccessibilityService (lihat 10.2) |
| CI/CD | GitHub Actions | `flutter analyze` + test otomatis tiap PR |

### 10.2 Constraint Teknis Penting

**iOS:**
- Blocking app di iOS **wajib** menggunakan Screen Time API (framework FamilyControls, ManagedSettings, DeviceActivity) — tidak bisa dilakukan murni dari Dart/Flutter.
- Untuk distribusi ke App Store/TestFlight, wajib mengajukan **Family Controls Distribution Entitlement** (`com.apple.developer.family-controls`) ke Apple, **terpisah untuk main app dan tiap extension**. Tanpa entitlement disetujui, fitur blocking hanya berjalan di mode Development (Xcode lokal).
- Bagian blocking terjadwal (`DeviceActivityMonitorExtension`) berjalan sebagai extension terpisah di background — wajib ditulis native Swift, lepas dari kode Flutter utama.
- **Aksi:** submit entitlement request ke Apple di awal fase development (lihat detail risiko di 9.1) — proses ini bisa jadi bottleneck rilis paling signifikan.

**Android:**
- Google Play memperketat kebijakan AccessibilityService API efektif **28 Januari 2026** — hanya app dengan fungsi inti aksesibilitas yang boleh pakai API ini secara penuh. Oraurus **sebaiknya tidak bergantung** pada AccessibilityService untuk blocking.
- Pendekatan yang lebih aman secara kebijakan: `UsageStatsManager` (deteksi app foreground, butuh izin Usage Access) dikombinasikan dengan overlay window (`SYSTEM_ALERT_WINDOW`) untuk menampilkan block screen.
- Background service rawan dimatikan oleh Doze Mode & battery manager OEM (Samsung/Xiaomi/Huawei lebih agresif dari stock Android) — gunakan foreground service dengan notifikasi persisten, bukan background service biasa.

### 10.3 Prinsip Arsitektur & Best Practice

**Struktur folder — feature-first:**
```
lib/
  features/
    focus_session/
      data/
      domain/
      presentation/
    blocklist/
    stats/
  core/
    services/
    utils/
    widgets/
```

**Aturan lain:**
- Isolasi semua kode native (blocking) di balik satu abstraction layer di Dart (contoh: interface `BlockingService`) — UI/widget tidak boleh memanggil `MethodChannel` secara langsung.
- Business logic tidak boleh ditaruh di widget — widget murni untuk presentation, logic ada di domain layer.
- Unit test untuk domain layer (target coverage tinggi), widget test untuk komponen UI kritikal (timer, block screen).
- Logic blocking native (Swift/Kotlin) sulit di-unit-test dari Dart — wajib manual testing di device fisik, tidak bisa diandalkan lewat emulator/simulator saja.

## 11. Open Questions

- Platform prioritas: Android dulu, iOS, atau keduanya bersamaan?
- Model monetisasi: gratis, freemium, atau berbayar penuh?
- Apakah strict mode butuh "escape hatch" darurat (misal untuk keadaan mendesak)?
