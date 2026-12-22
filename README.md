# Seri Sungai Video

Skill membuat episode video animasi memasak di tepi sungai dengan gaya konsisten dari video referensi.

## Ciri gaya

Animasi flat 2D sederhana persis referensi, sungai teal jernih berbatu lumut, hanya dua tangan berlengan oranye tanpa wajah, alat kayu dan bambu tradisional, bara api, mood tenang dan cozy, perubahan warna makanan saat matang, shot penutup hidangan di tepi sungai.

## Aturan kualitas (revisi)

Revisi ini dibuat setelah episode awal dinilai masih kacau: jumlah bahan berubah-ubah, posisi tangan aneh, lengan oranye terpotong, dan gaya melenceng jadi ilustrasi detail.

- Satu bahan utama per episode, jumlah bahan dikunci sebelum generate dan ditulis di setiap prompt
- Generate per klip (3 klip x 10 detik), bukan sekali 30 detik
- Foto anchor tiap shot dibuat dan disetujui dulu, terutama posisi tangan dan gaya
- Klip 1 dibuat dulu dan ditunjukkan untuk persetujuan sebelum lanjut
- Tiap klip di-QA frame demi frame; klip cacat digenerate ulang, tidak ditambal di akhir
- Koreografi tangan eksplisit: tangan kiri dari kiri bawah, kanan dari kanan bawah, lengan oranye terlihat di semua shot, keranjang disangga dari bawah
- Audio selalu dibuat baru mengikuti adegan, tanpa musik, tanpa narasi, tidak menyalin audio referensi
- Label `@moveveyraa` dipasang sebagai overlay setelah render supaya ejaannya presisi, ukuran sedang di kanan bawah
- Video final dikirim sekalian dengan link download

## Isi repo

- `SKILL.md` alur kerja utama membuat episode baru
- `references/style-guide.md` patokan gaya visual, aturan tangan, kunci jumlah, master prompt, negative prompt, aturan audio, checklist QA
- `references/episode-templates.md` pola naskah episode dengan kunci jumlah, termasuk contoh ikan bakar bumbu kuning lengkap dengan prompt siap pakai
- `assets/contact-sheet.jpg` contoh visual referensi gaya
- `scripts/check_video.sh` cek durasi, resolusi, codec video dan audio, ukuran video
- `scripts/add_label.sh` pasang label `@moveveyraa` sebagai overlay post-render
- `video-referensi/` video referensi udang bakar telur jamur tanpa musik (31 detik; potong di bawah 30 detik sebelum dipakai sebagai referensi)

## Cara pakai

Simpan folder skill ini sebagai `~/workspace/custom-skills/seri_sungai_video/` (pakai underscore, sesuai path yang dirujuk di dalam skill), lalu minta Muse membuat episode baru dengan menyebut hidangannya. Muse akan menyampaikan konsep dan kunci jumlah bahan dulu, membuat foto anchor, lalu generate klip pertama untuk persetujuan sebelum melanjutkan.

## Revisi gaya raisaa — 21 Des 2026

Setelah Episode 2 (lele jumbo bakar sambal terasi) bolak-balik gagal di klip sajian, aturan gaya diperketat:

- Tangan tepat dua total, kecil dan wajar; tidak ada lagi empat tangan
- Ikan matang kaku dan diam total, pipi/insang tidak gerak-gerak, kepala matang keemasan merata
- Adegan memindahkan ikan ke daun pisang harus terlihat penuh, bukan cut teleport
- Membalik ikan sangat pelan lalu didiamkan dulu; gerakan aneh dibuang
- Jeroan dikeluarkan tersamar tanpa darah/gore, aman untuk Facebook
- QA frame demi frame wajib lolos sebelum klip dikirim ke raisaa

Detailnya ada di bagian "Revisi gaya raisaa" pada `SKILL.md` dan `references/style-guide.md`, riwayat perubahannya di `CHANGELOG.md`, dan contoh terapan Episode 2 di `examples/episode-02-lele-jumbo.md`.
