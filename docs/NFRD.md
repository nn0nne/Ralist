# NFRD: Ralist

Status: draft, 2026-12-31. Angka target adalah usulan awal.

| ID     | Kebutuhan                | Target                                                                                                                    | Cara cek                                                      |
| ------ | ------------------------ | ------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------- |
| NFR-01 | Halaman cepat            | LCP di bawah 2,5 detik pada profil ponsel Lighthouse                                                                      | Lighthouse                                                    |
| NFR-02 | Ukuran kecil             | JavaScript awal di bawah 150 KB gzip, tanpa hls.js                                                                        | Hasil `pnpm build`                                            |
| NFR-03 | Katalog segar            | Sinkronisasi mingguan; radio yang ditandai rusak oleh sumber tidak masuk                                                  | Tanggal sinkronisasi di katalog                               |
| NFR-04 | Aman                     | Semua stream memakai HTTPS; server tidak menerima URL bebas dari pengguna                                                 | Tes katalog dan tes endpoint                                  |
| NFR-05 | Aksesibel                | Semua fungsi bisa dipakai dengan keyboard; kontras memenuhi WCAG 2.2 AA                                                   | Cek manual dan axe                                            |
| NFR-06 | Kompatibel               | Dua versi terbaru Chrome, Firefox, dan Safari, termasuk Chrome Android dan Safari iOS                                     | Cek manual per rilis                                          |
| NFR-07 | Tanpa telemetri          | Tanpa akun, pelacak, analytics, dan laporan klik ke Radio Browser. Request hanya ke Ralist, server stasiun, dan host logo | Tinjau request jaringan                                       |
| NFR-08 | Murah dan mudah dipindah | Muat dalam paket Vercel Hobby; audio tidak lewat server Ralist; `web/` tidak bergantung pada fitur khusus Vercel          | Dashboard Vercel; jalankan hasil build di server statis biasa |

## Catatan

- Browser mengirim request langsung ke server stasiun, sehingga stasiun dapat melihat alamat IP pendengar. Hal yang sama berlaku untuk host logo. Hal ini perlu disebut di halaman tentang.
- Vercel mencatat request di sisinya sendiri. Ralist tidak mengaktifkan Vercel Analytics. Self-host menghilangkan ketergantungan ini.
- Ketersediaan stream bergantung pada stasiun, sehingga tidak ada target uptime untuk audio.
