# FRD: Ralist

Status: draft, 2026-12-31. Konteks ada di [PRD](PRD.md).

## Versi 0.1

### FR-01 Memilih negara

- Pengguna dapat memilih Jepang atau Indonesia.
- Setiap negara menampilkan nama, jumlah radio, dan jam lokal. Indonesia memakai WIB sebagai jam lokal.
- Negara tersimpan di URL, sehingga halaman bisa dibagikan dan tombol kembali berfungsi.

### FR-02 Melihat daftar radio

- Daftar menampilkan nama radio, logo bila ada, dan wilayah bila ada.
- Logo yang gagal dimuat diganti dengan tampilan bawaan.
- Urutan awal berdasarkan popularitas dari sumber data.
- Semua jenis radio ditampilkan, termasuk berita, obrolan, dan radio hobi.

### FR-03 Mencari radio

- Pengguna dapat menyaring daftar berdasarkan nama. Huruf besar dan kecil dianggap sama.
- Bila tidak ada hasil, tampil pesan kosong.

### FR-04 Memutar radio

- Klik pada radio langsung memutarnya dan menghentikan radio sebelumnya.
- Pemutar selalu terlihat dan berisi nama radio, putar/berhenti, dan volume.
- Pemutar menampilkan status: memuat, memutar, berhenti, atau gagal.
- Berpindah negara tidak menghentikan radio yang sedang diputar.
- Menekan putar setelah berhenti menyambung ke siaran langsung, bukan melanjutkan buffer lama.

### FR-05 Menangani stream gagal

- Bila stream gagal atau tidak berbunyi dalam 15 detik, tampil pesan gagal dan tombol coba lagi.
- Ralist tidak berpindah ke radio lain secara otomatis.

### FR-06 Memutar acak

- Tombol "Acak" memutar satu radio acak dari negara yang dipilih, selain radio yang sedang diputar.

### FR-07 Atribusi sumber

- Website menampilkan sumber katalog beserta tautannya, sesuai [REFERENCES](REFERENCES.md).

## Versi 0.2

### FR-08 Lagu yang sedang diputar

- Pemutar menampilkan judul dan artis bila stream menyediakannya.
- Teks diperbarui paling lambat 30 detik setelah lagu berganti.
- Bila metadata tidak ada, pemutar hanya menampilkan nama radio, tanpa pesan error.

## Versi 0.3

### FR-09 PWA

- Website dapat dipasang di Android dan desktop.
- Kontrol media sistem menampilkan nama radio, lagu bila ada, serta tombol putar dan berhenti.
- Tanpa koneksi, aplikasi tetap terbuka dan menjelaskan bahwa radio butuh internet.
