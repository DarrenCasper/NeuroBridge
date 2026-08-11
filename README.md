# NeuroBridge

Aplikasi pendamping untuk orang tua dan terapis dalam memahami kebutuhan emosional anak dengan autisme nonverbal.

Dikembangkan oleh tim Teknik Biomedik dan Teknik Komputer, Institut Teknologi Sepuluh Nopember, untuk **Pagelaran Mahasiswa Nasional (PMN) Bidang TIK — Desain Pengalaman Pengguna**.

> "NeuroBridge: Menjembatani Komunikasi, Memahami Emosi."

---

## Tentang

Sekitar 25% anak dengan Autism Spectrum Disorder (ASD) bersifat nonverbal, sehingga kesulitan menyampaikan kebutuhan dan emosinya. Hal ini membuat orang tua dan terapis sering harus menebak, dan informasi perkembangan anak tersebar di berbagai tempat — percakapan lisan, chat pribadi, catatan guru — tanpa satu riwayat yang bisa dilihat bersama.

NeuroBridge menjembatani ini dengan empat hal:

- **Kartu Emosi Anak** — media komunikasi visual berbasis AAC (Augmentative and Alternative Communication) agar anak bisa mengekspresikan perasaan tanpa kata-kata.
- **Jurnal Harian** — pencatatan aktivitas, pemicu, dan respons anak yang bisa diakses bersama oleh orang tua, guru, dan terapis.
- **Mode Tenang** — panduan regulasi emosi yang cepat dijangkau saat anak mengalami distress atau meltdown.
- **Perkembangan** — dashboard yang menampilkan pola emosi anak dari waktu ke waktu, berbasis data, bukan tebakan.

Dibangun dengan pendekatan **Design Thinking** (Empathize, Define, Ideate, Prototype, Test) bekerja sama dengan SLB Optimal Surabaya dan KidsPodu Therapy Center.

Solusi ini mendukung **SDG 3** (Good Health and Well-being), **SDG 4** (Quality Education), dan **SDG 10** (Reduced Inequalities).

---

## Status proyek

Repo ini berisi implementasi **antarmuka (UI/UX)** dalam Flutter. Backend, autentikasi, dan penyimpanan data akan ditambahkan pada fase berikutnya — untuk saat ini seluruh data berasal dari fixture di memori agar aplikasi bisa dijalankan dan dinilai sepenuhnya tanpa server.

| Fase | Cakupan | Status |
|---|---|---|
| 1 | Fondasi — tema, token warna/tipografi, komponen dasar | ✅ Selesai |
| 2 | Shell navigasi — bottom nav, FAB Mode Tenang | ⬜ |
| 3 | Model data & fixture | ⬜ |
| 4 | Beranda | ⬜ |
| 5 | Kartu Emosi | ⬜ |
| 6 | Jurnal Harian | ⬜ |
| 7 | Mode Tenang | ⬜ |
| 8 | Perkembangan (dashboard) | ⬜ |
| 9 | Onboarding, autentikasi, profil, pengaturan | ⬜ |
| 10 | Motion & aksesibilitas pass | ⬜ |

Detail lengkap tiap fase ada di [`SPEC.md`](./SPEC.md).

---

## Tumpukan teknologi

| Layer | Pilihan |
|---|---|
| Framework | Flutter |
| Navigasi | `go_router` (`StatefulShellRoute`) |
| State management | `flutter_riverpod` |
| Model data | `freezed` + `json_serializable` |
| Data (saat ini) | Repository in-memory berbasis fixture |
| Data (rencana) | `drift` (cache lokal) + Supabase (remote & auth) |
| Grafik | `fl_chart` |
| Animasi | `flutter_animate` |
| Font | Plus Jakarta Sans (dibundel lokal) |
| Lint | `very_good_analysis` |

---

## Struktur proyek

```
lib/
  core/
    theme/        token warna, tipografi, tema aplikasi
    router/       konfigurasi go_router
    widgets/      komponen dasar (NbCard, NbButton, NbEmotionTile, dst.)
    utils/        format tanggal, haptics
  features/
    onboarding/
    auth/
    home/
    emotion_cards/
    journal/
    calm_mode/
    progress/
    child_profile/
    settings/
  data/
    fixtures/      data contoh (seed data)
```

Setiap fitur mengikuti struktur `domain/` (model + interface repository), `data/` (implementasi in-memory), `presentation/` (layar), `widgets/` (komponen khusus fitur).

---

## Menjalankan proyek

```bash
flutter pub get
flutter run
```

Tidak ada konfigurasi environment atau API key yang diperlukan — seluruh data bersumber dari fixture di `data/fixtures/seed_data.dart`.

---

## Desain

- **Palet warna** — chrome (latar, kartu, navigasi) menggunakan nuansa ungu netral (`iris`) dan putih; warna jenuh hanya dipakai untuk merepresentasikan emosi anak, tidak untuk elemen antarmuka lainnya.
- **Tipografi** — Plus Jakarta Sans.
- **Prinsip aksesibilitas** — setiap emosi selalu direpresentasikan dengan kombinasi warna + emoji + label teks, tidak pernah warna saja.

Rincian lengkap token desain, tata letak tiap layar, dan spesifikasi motion ada di [`SPEC.md`](./SPEC.md).

---

## Tim

| Nama | Peran |
|---|---|
| Izza Azizah | UX Researcher |
| Yedija Keanu Budi | UI Designer |
| Darren Dexter Thio | Front End Programmer |

Dosen pembimbing: Nada Fitrieyatul Hikmah, S.T., M.T.

Mitra penelitian: SLB Optimal Surabaya, KidsPodu Therapy Center.
