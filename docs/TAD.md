# TAD: Ralist

Status: draft, 2026-12-31

## Gambaran

```text
Radio Browser API --> skrip sinkronisasi --> katalog JSON di repo
                                                  |
                                                  v
                                       web/ (statis, di Vercel, lalu self-host)
                                                  |
Server stasiun radio ----- audio langsung ----> browser
        |
        +--> server/ (mulai 0.2, self-host, hanya metadata lagu) --> browser
```

## Komponen

| Bagian             | Teknologi                                           | Peran                                          |
| ------------------ | --------------------------------------------------- | ---------------------------------------------- |
| `web/`             | React 19, Vite 8, TypeScript                        | Seluruh UI dan pemutar                         |
| Katalog            | Satu berkas JSON per negara                         | Data radio, dibuat oleh skrip                  |
| Skrip sinkronisasi | Node 24, dijalankan manual atau oleh GitHub Actions | Mengambil, menyaring, dan menulis katalog      |
| `server/`          | Hono                                                | Tidak dipakai di 0.1; endpoint metadata di 0.2 |
| Lingkungan kerja   | devenv                                              | Node 24, pnpm 12, dan alat editor              |

## Data hasil pengukuran

Diukur dari Radio Browser pada 2026-12-31. Baris stream hidup, ICY, dan CORS berasal dari satu kali uji pada sampel acak 60 stream HTTPS per negara, dari satu lokasi.

| Ukuran                                   | Jepang     | Indonesia  |
| ---------------------------------------- | ---------- | ---------- |
| Radio tidak ditandai rusak               | 150        | 646        |
| Memakai HTTPS                            | 116        | 550        |
| Hanya HTTP di sumber                     | 34         | 96         |
| Dari yang HTTP, berfungsi lewat HTTPS    | 10         | 16         |
| HLS                                      | 24         | 18         |
| Punya koordinat                          | 22         | 242        |
| Punya wilayah                            | 59         | 172        |
| Stream hidup                             | 50 dari 60 | 46 dari 60 |
| Hidup dan mengirim metadata ICY          | 32 dari 60 | 43 dari 60 |
| Mengizinkan browser meminta metadata ICY | 20 dari 60 | 31 dari 60 |

## Keputusan

### 1. Katalog statis, tanpa database

Data berubah pelan dan jumlahnya di bawah seribu. JSON di repo cukup, gratis, dan perubahannya terlihat di git. Website juga tetap berjalan saat Radio Browser mati.

### 2. Sumber katalog adalah Radio Browser

Datanya domain publik dan API-nya terbuka, sehingga scraper tidak diperlukan. Skrip mengambil semua radio yang tidak ditandai rusak, mencoba versi HTTPS untuk radio HTTP, dan membuang duplikat. Radio yang hanya berfungsi lewat HTTP tidak masuk. Daftar blokir hanya untuk permintaan penghapusan dari stasiun, bukan untuk menyaring jenis radio. IPRD menjadi kandidat tambahan. Lihat [REFERENCES](REFERENCES.md).

### 3. Audio langsung dari stasiun ke browser

Pedoman fair use Vercel melarang proxy, dan proxy audio juga memakan bandwidth. Akibatnya, radio yang hanya tersedia lewat HTTP tidak bisa diputar di halaman HTTPS: 24 radio Jepang dan 80 radio Indonesia menurut pengukuran di atas.

Audio diputar dengan elemen `<audio>` tanpa atribut `crossorigin`. HLS memakai dukungan bawaan browser, dengan hls.js yang dimuat hanya bila dibutuhkan.

### 4. Metadata lagu lewat server

Hanya sebagian stream yang mengizinkan browser meminta metadata ICY, dan cara itu mengunduh stream dua kali. Server membuka stream sebentar, membaca satu blok metadata, lalu menutupnya.

- Endpoint menerima ID radio dari katalog, bukan URL, untuk mencegah SSRF.
- Hasil di-cache singkat, dan ada batas waktu serta batas ukuran baca.
- Server dijalankan di host milik pemilik projek, bukan di Vercel, karena aturan Vercel tentang proxy dan scraper. Host dan cara deploy belum ditentukan.
- Bila server tidak tersedia, website tetap berfungsi tanpa judul lagu.
- Server tidak menyimpan catatan radio apa yang didengar pengguna.
- Stream HLS tidak memakai ICY, sehingga tidak didukung di 0.2.

### 5. Sinkronisasi tidak berjalan di Vercel

Pedoman fair use Vercel melarang scraper. Sinkronisasi dijalankan lokal atau di GitHub Actions, dan hasilnya di-commit.

### 6. Android Auto bukan target PWA

Menurut dokumentasi Android, aplikasi media di Android Auto harus menyediakan `MediaBrowserService` atau memakai Cars App Library. Keduanya kode Android native, sehingga PWA tidak akan muncul sebagai aplikasi di layar mobil.

- PWA tetap dapat memutar audio ke speaker mobil lewat ponsel. Kontrol dari setir atau layar mobil perlu diuji di mobil sungguhan.
- Bila nanti diperlukan, buat aplikasi Android kecil yang membaca katalog yang sama. Pemasangan APK tanpa Play Store perlu diuji dulu, termasuk opsi "Unknown sources" di pengaturan developer Android Auto.

## Yang perlu dirapikan di repo

Belum diubah, dan tidak menghalangi docs.

- `web/` masih berisi halaman contoh Vite.
- `server/README.md` memakai npm, padahal projek memakai pnpm.
- `server/` memakai `@types/node` 26, padahal runtime-nya Node 24.
- `web/` memakai TypeScript 6, sedangkan `server/` memakai TypeScript 7.
