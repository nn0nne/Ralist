# PRD: Ralist

Status: draft, 2026-12-31

## Visi

Ralist (**Ra**dio **list**) adalah website radio online dengan UI sederhana. Pengguna memilih negara, melihat daftar radionya, lalu mendengarkan.

## Prinsip

- **Bebas dan open source sampai ke intinya.** Kode berlisensi MIT.
- **Tanpa telemetri.** Tidak ada analytics, pelacak, atau akun, selamanya.
- **Semua radio diterima.** Musik, berita, obrolan, dan radio hobi masuk selama bisa diputar.

Alasan setiap keputusan dicatat di [DECISIONS](DECISIONS.md).

## Masalah

[Radio Garden](https://radio.garden) punya katalog yang bagus, tetapi globe 3D terasa berlebihan untuk pengguna yang hanya ingin menjelajahi radio di satu atau dua negara. Sebaliknya, daftar polos menghilangkan rasa "sedang berkunjung ke suatu tempat" dan unsur kebetulan yang membuat globe menyenangkan.

## Pengguna

Pengguna pertama adalah pemilik projek: menjelajah radio per negara, bukan per genre, terutama Jepang dan Indonesia.

## Arah UI: jembatan antara globe dan list

Yang dipertahankan dari globe adalah rasa tempat dan kebetulan, bukan globe-nya.

1. **List sebagai layar utama.** Cepat, mudah diakses, dan nyaman di ponsel.
2. **Rasa tempat.** Setiap negara menampilkan jam lokalnya. Radio menampilkan wilayahnya bila datanya ada.
3. **Kebetulan.** Tombol "Acak" memutar satu radio acak dari negara yang dipilih.
4. **Peta datar per negara, menyusul.** Peta 2D wilayah (provinsi atau prefektur) berfungsi sebagai filter untuk list, bukan pengganti list.

Peta tidak masuk rilis pertama karena data lokasinya belum cukup: hanya 22 dari 150 radio Jepang dan 242 dari 646 radio Indonesia yang punya koordinat.

## Lingkup per versi

| Versi | Isi                                                                                 |
| ----- | ----------------------------------------------------------------------------------- |
| 0.1   | Katalog Jepang dan Indonesia, list, cari nama, putar, acak, deploy ke Vercel        |
| 0.2   | Self-host milik pemilik projek, metadata lagu yang sedang diputar (judul dan artis) |
| 0.3   | PWA: bisa dipasang, kontrol media di layar kunci                                    |
| Nanti | Peta datar per negara, negara lain, Android Auto                                    |

## Di luar lingkup

- Akun pengguna, komentar, dan fitur sosial.
- Filter genre.
- Globe 3D.
- Merekam atau menyiarkan ulang audio.
- Pendaftaran ke Google Search, untuk awal.
- Panduan self-host untuk orang lain. Boleh dilakukan, tetapi bukan prioritas.

## Kriteria sukses 0.1

- Dari membuka website sampai radio berbunyi cukup dua kali klik: pilih negara, pilih radio.
- Website bisa dibuka dari tautan di repo GitHub.
- Pemilik projek memakainya untuk mendengarkan radio Jepang dan Indonesia sehari-hari.

## Risiko

| Risiko                                                                           | Penanganan                                                  |
| -------------------------------------------------------------------------------- | ----------------------------------------------------------- |
| Katalog Jepang kecil, dan sebagian isinya radio hobi, bukan siaran FM/AM Jepang  | Terima semuanya; cari sumber tambahan yang lisensinya jelas |
| Sebagian radio hanya tersedia lewat HTTP dan tidak bisa diputar di halaman HTTPS | Coba versi HTTPS saat sinkronisasi; sisanya tidak masuk     |
| Stream mati                                                                      | Sinkronisasi berkala dan pesan error yang jelas             |
| Stasiun meminta radionya dihapus                                                 | Hapus lewat daftar blokir katalog                           |
| Android Auto tidak bisa dicapai lewat PWA                                        | Lihat keputusan 6 di [TAD](TAD.md)                          |
