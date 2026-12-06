# Game Pong Berbasis RISC-V RV32I pada FPGA Basys 3

Implementasi permainan klasik **Pong** di atas prosesor soft-core **RISC-V RV32I** pada papan FPGA **Digilent Basys 3**, dilengkapi periferal **Timer 32-bit** berbasis Memory-Mapped I/O (MMIO) untuk pengukuran siklus eksekusi CPU secara real-time.

## Anggota Kelompok 02 (Sistem Tertanam D)
| No | Nama Lengkap | NIM | Peran |
| :-: | :--- | :--- | :--- |
| 1 | Yazid Rizki Nafik | 25090620047 | Ketua Kelompok & Pengembang Utama Sistem (RTL & Firmware) |
| 2 | Nivedita Vega Putri Suyudianto | 25090620054 | Koordinator Laporan Akhir & Dokumentasi Spesifikasi |
| 3 | Farih Dwi Azar Arrahman | 25090620046 | Penyunting Video Demonstrasi & Dokumentasi Arsitektur |
| 4 | Olsa Ananda Raymuna | 25090620051 | Pengisi Narasi Video & Analisis Komparasi ISA |
| 5 | Fakhri Riski Fadhillah | 25090620048 | Koordinator Presentasi & Dokumentasi Pengujian |

## Fitur yang Selesai
- **Mode 1 Pemain (1P vs AI):** Pemain mengendalikan raket kiri melawan lawan komputer (AI) otomatis pada raket kanan.
- **Mode 2 Pemain (2P):** Pertandingan dua pemain secara langsung pada satu layar monitor VGA (640x480 @ 60 Hz).
- **Sistem Skor & Kondisi Menang:** Skor diperbarui secara real-time; pemain pertama yang mencapai **7 poin** memenangkan pertandingan (layar Game Over).
- **Fitur Jeda (Pause) & Reset:** Permainan dapat dijeda sementara tanpa mereset posisi bola maupun skor, serta dapat diulang kembali setelah Game Over.
- **Profiling Siklus Perangkat Keras:** Sakelar `SW0` pada Basys 3 menampilkan jumlah siklus clock fungsi `game_update()` ke layar 7-segment.

## Kontrol Keyboard & Board Basys 3
| Input | Fungsi |
| :--- | :--- |
| Tombol `1` / `2` atau `W` / `S` (Menu) | Memilih mode 1 Player (vs AI) atau 2 Player |
| Tombol `W` / `S` (Keyboard) | Menggerakkan raket Player 1 (kiri) ke atas dan ke bawah |
| Panah Atas / Bawah atau `BTNU` / `BTND` | Menggerakkan raket Player 2 (kanan) ke atas dan ke bawah (mode 2P) |
| Tombol `P` (Keyboard) | Menjeda (`Pause`) dan melanjutkan permainan |
| Tombol `Enter` / `Spasi` | Memulai ulang pertandingan setelah layar Game Over |
| Tombol `BTNC` (Tengah Board) | Melakukan reset sistem kembali ke menu utama |
| Sakelar `SW0` (Board Basys 3) | Menampilkan jumlah siklus Timer 32-bit pada display 7-segment |

## Tugas Tambahan Perangkat Keras (Timer 32-Bit MMIO)
- **Modul Periferal:** `hw/periph/cycle_timer.vhd` (diverifikasi dengan testbench `hw/sim/tb_timer.vhd`).
- **Cara Kerja:** Pencacah naik (*up-counter*) sinkron 32-bit yang berdetak pada clock sistem **100 MHz** (resolusi 10 ns per siklus) dan terhubung ke bus prosesor melalui alamat **Memory-Mapped I/O (MMIO)**.
- **Pengukuran Performa:** Firmware mereset dan mengaktifkan pencacah tepat sebelum memanggil fungsi logika `game_update()`, kemudian membaca selisih siklus clock setelah fungsi selesai dieksekusi dan menampilkannya dalam format heksadesimal ke layar **7-segment** saat sakelar `SW0` dinaikkan (`ON`).

## Cara Build Firmware & Bitstream
1. **Kompilasi Firmware (MSYS2 UCRT64):** Buka terminal pada direktori utama proyek dan jalankan perintah `make` menggunakan toolchain `riscv-none-elf-gcc` (`-march=rv32i -mabi=ilp32`) untuk mengompilasi kode di folder `sw/` dan memperbarui `hw/mem/program_init.vhd`.
2. **Sintesis & Bitstream (AMD Vivado):** Buka proyek Vivado untuk sumber RTL di folder `hw/`, lalu jalankan **Run Synthesis**, **Run Implementation**, dan **Generate Bitstream** hingga menghasilkan berkas `release/rv32_game.bit`.
3. **Pemrograman Board:** Hubungkan **Digilent Basys 3** ke PC, monitor VGA, dan keyboard USB, lalu programkan `release/rv32_game.bit` melalui **Hardware Manager**.

## Video Demonstrasi
- **YouTube:** [Tempelkan Link Video YouTube Kelompok 02 di Sini]
