# Ralist

Website radio online sederhana, berbasis negara. Dimulai dari Jepang dan Indonesia.

## Sumber kebenaran

Semua arah projek ada di `docs/`, bukan di memory agent. Baca sebelum mengubah perilaku:

- `docs/PRD.md`: visi, prinsip, lingkup per versi
- `docs/FRD.md`: perilaku fitur
- `docs/NFRD.md`: target kualitas
- `docs/TAD.md`: arsitektur dan batasan teknis
- `docs/DECISIONS.md`: keputusan beserta alasannya
- `docs/REFERENCES.md`: sumber data dan lisensi

Keputusan baru dari percakapan dicatat di `docs/DECISIONS.md` pada perubahan yang sama, dan dokumen terkait ikut diperbarui.

## Aturan tetap

- Tanpa telemetri, analytics, pelacak, atau akun.
- Audio diputar langsung dari stasiun, tidak lewat server Ralist.
- Server menerima ID radio dari katalog, tidak pernah URL dari pengguna.
- Sumber data baru hanya dipakai bila lisensinya jelas, lalu dicatat di `docs/REFERENCES.md`.
- `mise.toml` adalah artefak. Jangan dihapus atau dipakai; lingkungan kerja ada di `devenv.nix`.

## Perintah

Jalankan di dalam `devenv shell`. `web/` dan `server/` adalah paket pnpm terpisah.

- `web/`: `pnpm dev`, `pnpm build`, `pnpm lint`
- `server/`: `pnpm dev`, `pnpm build`

Docs ditulis dalam bahasa Indonesia.
