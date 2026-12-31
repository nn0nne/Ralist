# Catatan Keputusan

Keputusan produk dan projek beserta alasannya. Rincian teknis ada di [TAD](TAD.md). Bila sebuah keputusan berubah, tambahkan entri baru dan tandai entri lama sebagai diganti.

## 2026-12-31

| ID   | Keputusan                                                                                               | Alasan                                                                                                                 |
| ---- | ------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------- |
| D-01 | List menjadi layar utama, dengan jam lokal, wilayah, dan tombol "Acak". Peta datar per negara menyusul  | Menengahi globe yang berlebihan dan list yang terlalu polos. Data lokasi belum cukup untuk peta                        |
| D-02 | Navigasi berbasis negara, bukan genre. Mulai dari Jepang dan Indonesia                                  | Sesuai cara pemilik projek menjelajah radio                                                                            |
| D-03 | Semua radio yang tersedia dan bisa diputar dimasukkan, termasuk radio hobi, berita, dan siaran nonmusik | Pemilik projek mendengarkan semuanya. Tidak ada kurasi berdasarkan jenis atau selera                                   |
| D-04 | Radio Browser menjadi sumber katalog; tanpa scraper                                                     | Data domain publik dengan API terbuka                                                                                  |
| D-05 | Rilis awal di Vercel, lalu pindah ke self-host milik pemilik projek                                     | Mulai dengan mudah dan gratis, lalu pegang kendali sendiri                                                             |
| D-06 | Metadata lagu dibangun bersama rencana self-host                                                        | Aturan Vercel tentang proxy dan scraper berisiko untuk fitur ini                                                       |
| D-07 | Self-host oleh orang lain dimungkinkan, tetapi bukan prioritas                                          | Self-host terutama untuk instance pemilik projek                                                                       |
| D-08 | Tanpa telemetri, selamanya                                                                              | Ralist bebas dan open source sampai ke intinya                                                                         |
| D-09 | Tidak didaftarkan ke Google Search untuk awal. Tidak memakai `noindex`                                  | Pengguna awal datang dari tautan di repo. Muncul di Google nanti adalah hal yang diinginkan, jadi tidak perlu diblokir |
| D-10 | PWA di 0.3. Android Auto bukan target PWA                                                               | Android Auto butuh kode Android native                                                                                 |
| D-11 | Lisensi MIT                                                                                             | Bebas dipakai dan diubah, dengan syarat pemberitahuan hak cipta Ralist ikut disertakan                                 |
| D-12 | Lingkungan kerja memakai devenv tanpa direnv. `mise.toml` disimpan sebagai artefak                      | Pemilik projek pindah dari mise, dan devenv punya aktivasi otomatis sendiri                                            |

## Catatan lisensi MIT

MIT mengizinkan siapa pun memakai, mengubah, dan menjual kode Ralist. Syaratnya, pemberitahuan hak cipta dan teks lisensi harus ikut di setiap salinan kode. MIT tidak mewajibkan nama Ralist terlihat di tampilan website turunan; README hanya memintanya sebagai permohonan.
