# Wallet Watch: Pertanyaan yang sering diajukan

## Dasar-dasar

### Apa itu Wallet Watch?
Wallet Watch adalah dasbor pengeluaran pribadi. Anda mengimpor rekening koran bank, lalu aplikasi menunjukkan ke mana uang Anda pergi: pengeluaran per kategori, bulan demi bulan dan minggu demi minggu, dibandingkan dengan pendapatan Anda. Anda juga bisa memantau anggaran dan target tabungan.

### Apakah saya perlu akun atau langganan?
Tidak. Tidak ada pendaftaran, akun, atau langganan. Wallet Watch gratis dan sepenuhnya berjalan di ponsel Anda.

### Apakah aplikasi ini terhubung ke bank saya?
Tidak. Wallet Watch tidak pernah terhubung ke bank Anda atau ke apa pun. Anda sendiri yang mengunduh rekening koran dari bank dan memilih mana yang akan diimpor.

### Di ponsel apa aplikasi ini berjalan?
Android 11 atau yang lebih baru. Aplikasi dipasang dari file APK di halaman rilis GitHub proyek, dan versi berikutnya terpasang sebagai pembaruan tanpa menghilangkan data Anda.

### Apa yang ditunjukkan data contoh?
Sampai Anda mengimpor rekening koran sendiri, dasbor menampilkan angka karangan agar Anda bisa melihat cara kerja semuanya. Label "Data contoh" di samping judul setiap bagian mengingatkan Anda. Mengimpor rekening koran sendiri akan menggantikan data contoh.

---

## Mengimpor rekening koran

### File apa saja yang bisa saya impor?
- **Rekening koran bank PDF**, termasuk yang dilindungi kata sandi.
- **File CSV** yang diunduh dari bank Anda.
- **File Excel** (.xlsx) yang diunduh dari bank Anda. File .xls lama perlu disimpan dulu sebagai .xlsx atau CSV.
- **File OFX, QFX, dan QBO**, unduhan yang ditawarkan banyak bank untuk Quicken, QuickBooks, atau Microsoft Money. Tanggal, jumlah, dan uang masuk atau keluar dibaca dengan tepat dari file ini.
- **File QIF**, format Quicken lama yang masih ditawarkan banyak bank.

Anda bisa memilih hingga 12 file sekaligus. Setiap file bisa berukuran hingga 20 MB.

### Bagaimana cara mengimpor?
Ketuk **Impor** di bagian atas dasbor dan pilih file Anda. Di komputer, Anda juga bisa melepas file di mana saja di halaman. Untuk data CSV, OFX, atau QIF, Anda juga bisa menempelkan isi file ke kotak di bawah **Gunakan data Anda sendiri** lalu ketuk **Muat data yang ditempel**.

### Bisakah saya memeriksa apa yang diimpor sebelum disimpan?
Bisa. Setiap impor membuka layar tinjauan yang mencantumkan transaksi yang ditemukan, dan tidak ada yang disimpan sampai Anda mengonfirmasi. Di layar itu Anda bisa:
- menghapus centang transaksi yang tidak Anda inginkan;
- memperbaiki kategori yang salah tebak;
- memilih rekening tujuan transaksi;
- memilih **Tambahkan ke data saya** atau **Ganti data saya**.

### Bagaimana dengan PDF yang dilindungi kata sandi?
Wallet Watch meminta kata sandinya. Pilih **Buka** untuk membaca file, atau **Lewati file ini** untuk melewatinya dan melanjutkan dengan file lain. Kata sandi hanya dipakai untuk membuka file. Kata sandi tidak pernah disimpan.

### Bisakah saya menghentikan impor di tengah jalan?
Bisa. Tutup jendela "Membaca rekening koran", atau gunakan gestur Kembali di ponsel Anda. Pembacaan langsung berhenti dan tidak ada apa pun dari impor itu yang disimpan.

### Bagaimana jika saya mengimpor rekening koran yang sama dua kali?
Wallet Watch mengenali transaksi yang sudah ada di data Anda, bahkan yang sudah Anda ganti namanya. Transaksi itu ditandai di layar tinjauan dan tidak dicentang, sehingga tidak ada yang ditambahkan dua kali.

### Kenapa beberapa PDF tidak bisa dibaca?
Rekening koran berupa gambar hasil pindai tidak memiliki teks yang bisa dibaca Wallet Watch. Unduh rekening koran dari bank Anda sebagai file PDF, CSV, Excel, OFX, atau QIF.

### Apa yang dibutuhkan file CSV atau Excel?
Setiap transaksi membutuhkan tanggal, keterangan, dan jumlah:
- kolom pedagang atau penerima bisa menggantikan keterangan;
- kolom debit bisa menggantikan jumlah;
- jika file memiliki kolom kategori, Wallet Watch memakainya; jika tidak, kategori ditebak dari keterangan;
- dalam file Excel, setiap lembar dengan kolom-kolom ini dibaca, dan baris di atas nama kolom dilewati.

### Bagaimana pendapatan dihitung?
Uang masuk dikelompokkan ke **Gaji** dan **Sampingan**, atau ke kategori pendapatan yang Anda buat sendiri. Sebagian uang masuk tidak dihitung sebagai pendapatan:
- **Transfer dan pembayaran kartu** tidak dimasukkan ke pendapatan.
- **Pengembalian dana** juga bukan pendapatan. Masing-masing mengurangi pengeluaran di kategori barang yang dibeli.
- **Bunga tabungan** tidak dimasukkan. Setiap impor memberi tahu berapa pembayaran bunga yang dilewati, sehingga Anda bisa menambahkannya sendiri jika ingin ikut dihitung.

### Bisakah saya menambah transaksi secara manual?
Bisa. Di bawah **Gunakan data Anda sendiri**, **Tambah pengeluaran atau pendapatan** memungkinkan Anda memasukkan pengeluaran, pendapatan, atau pengembalian dana. Anda memilih tanggal, keterangan, kategori, dan jumlahnya, serta rekeningnya jika Anda punya lebih dari satu.

---

## Menggunakan dasbor

### Bagaimana memilih tanggal yang ditampilkan?
Gunakan tombol di bagian atas: **30 hari**, **3 bulan**, **6 bulan**, **12 bulan**, **Tahun ini**, atau **Semua**. Anda juga bisa mengetik tanggal mulai dan akhir sendiri. Setiap bagian dasbor menyesuaikan.

### Bagaimana menyembunyikan atau menampilkan kategori?
Ketuk chip kategori di dekat bagian atas dasbor. Kategori yang disembunyikan tidak dimasukkan ke grafik dan total mana pun sampai Anda mengetuknya lagi.

### Apa yang ditunjukkan setiap bagian?

**Pengeluaran teratas**
Empat kategori pengeluaran teratas Anda untuk tanggal yang dipilih, dengan porsi masing-masing dan angka mingguannya. Total pengeluaran, rata-rata bulanan dan mingguan, serta kategori terbesar Anda ditampilkan bersama **Pengeluaran bulanan per kategori**.

**Target**
Anggaran pengeluaran dan target tabungan Anda, masing-masing dengan kemajuannya. Lihat "Target dan anggaran" di bawah.

**Pengeluaran bulanan per kategori**
Grafik batang bertumpuk untuk setiap bulan:
- Arahkan kursor ke atau ketuk sebuah bulan untuk melihat rinciannya.
- Ketuk kategori di atas grafik untuk menyembunyikan atau menampilkannya.
- Garis putus-putus merah adalah pendapatan Anda. Sakelar di samping "Pendapatan" menyalakan atau mematikan garis itu.

**Pendapatan**
Uang masuk dibandingkan dengan semua pengeluaran Anda:
- empat kotak: Pendapatan, Terpakai, Sisa, dan porsi pendapatan yang tersimpan;
- grafik lingkaran porsi setiap jenis pendapatan (ketuk atau arahkan kursor ke irisan atau baris untuk menyorotnya);
- **Tampilkan grafik**: grafik pendapatan bulan demi bulan;
- **Tampilkan transaksi**: pembayaran pendapatan Anda, tempat Anda bisa mengubah kategori setiap pembayaran atau membuat kategori pendapatan baru.

**Ke mana uangnya pergi**
Porsi setiap kategori dalam pengeluaran Anda. Beralih antara tampilan **Lingkaran**, **Batang**, dan **Peta pohon**, dan ketuk kategori untuk melihat transaksinya.

**Ringkasan mingguan**
Pengeluaran minggu demi minggu, dengan minggu rata-rata dan pendapatan Anda ditandai. Bagian ini juga menunjukkan rata-rata pengeluaran untuk setiap hari dalam seminggu dan sisa uang per minggu. Minggu berjalan dari Senin sampai Minggu.

**Minggu demi minggu**
Minggu penuh terbaru Anda (hingga delapan), masing-masing dibagi per kategori dan dibandingkan dengan minggu rata-rata Anda:
- minggu di atas rata-rata tampil merah, dengan selisih lebih banyak yang Anda belanjakan;
- minggu di bawah rata-rata tampil hijau, dengan selisih lebih sedikit yang Anda belanjakan.

**Transaksi**
Setiap transaksi pada tanggal yang dipilih. Anda bisa:
- mencari di keterangan;
- memfilter per kategori;
- mengubah kategori transaksi mana pun;
- mengganti nama transaksi (lihat di bawah).

### Bisakah saya mengganti nama transaksi?
Bisa. Ganti nama satu transaksi, atau centang **Ganti juga nama transaksi serupa** untuk mengganti nama setiap transaksi yang keterangannya memuat teks yang Anda pilih. Misalnya, Anda bisa mengganti nama semua isi ulang kartu perjalanan sekaligus.

---

## Kategori

### Kategori apa saja yang sudah tersedia?
**Pengeluaran:** Makanan, Transportasi, Hiburan, Langganan, Belanja, Tagihan, Kesehatan, Tempat tinggal, Tabungan, Investasi, Pinjaman, Kartu kredit, dan Lainnya.
**Pendapatan:** Gaji dan Sampingan.

### Bisakah saya membuat kategori sendiri?
Bisa. Anda bisa membuat hingga 30, masing-masing dengan nama, ikon, dan warnanya sendiri. Saat membuatnya, Anda memilih apakah untuk **Pengeluaran** atau **Pendapatan**. Anda bisa menambah kategori dari tempat-tempat ini:
- **Pengaturan → Kategori Anda → Tambah kategori**;
- tautan **Tambah kategori khusus** di bawah Ke mana uangnya pergi;
- tautan **Tambah kategori pendapatan** di atas pembayaran pendapatan Anda;
- **Kategori pendapatan baru…** di akhir daftar kategori pembayaran pendapatan. Ini memindahkan pembayaran itu ke kategori baru.

Kategori Anda sendiri muncul di setiap grafik, daftar, dan ekspor, sama seperti kategori bawaan.

### Apa yang terjadi jika saya menghapus salah satu kategori saya?
- Pengeluarannya pindah ke **Lainnya**.
- Pembayaran pendapatannya pindah ke **Sampingan**.

Sebelum apa pun dihapus, Anda diberi tahu berapa transaksi yang akan dipindahkan.

---

## Target dan anggaran

### Target jenis apa yang bisa saya tetapkan?
Ketuk **Tetapkan Target** untuk menambah salah satu jenis:
- **Anggaran pengeluaran:** batas untuk satu kategori per minggu, bulan, atau tahun, satu anggaran per kategori. Anggaran diperiksa terhadap minggu, bulan, atau tahun yang memuat akhir tanggal yang Anda pilih.
- **Target tabungan:** jumlah sasaran bernama dengan tanggal mulai dan tanggal selesai opsional. Anda bisa punya hingga tiga. Uang yang masuk ke Tabungan di antara tanggal-tanggal itu ikut dihitung. Jika Anda punya lebih dari satu target tabungan, yang paling lama diisi lebih dulu.

Garis tipis di bilah kemajuan setiap target menunjukkan posisi Anda jika lajunya merata. Anda bisa mengubah atau menghapus target kapan saja.

---

## Rekening

### Bisakah saya memisahkan rekening bank yang berbeda?
Bisa. Anda bisa punya hingga 12 rekening:
- tambahkan dengan tombol **+** di bagian atas;
- pilih rekening saat mengimpor, agar rekening korannya tetap di sana;
- beri nama setiap rekening di Pengaturan.

### Bisakah saya melihat semua rekening sekaligus?
Bisa. **Gabungkan rekening** menampilkannya sebagai satu, dan **Pisahkan rekening** memisahkannya lagi. Anda juga bisa menampilkan atau menyembunyikan setiap rekening. Jika rekening Anda dalam mata uang berbeda, menggabungkannya akan meminta kurs untuk masing-masing dan menampilkan semuanya dalam satu mata uang dengan kurs tersebut. Isi yang tersimpan di setiap rekening tidak berubah, dan **Ubah kurs** memungkinkan Anda memperbarui kurs. Untuk melihat rekening dalam mata uang lain, gunakan tombol bergambar dua koin dan panah di samping namanya (**Salin dalam mata uang lain**): pilih mata uangnya, masukkan kursnya, lalu salinan rekening dibuat dengan setiap jumlah dikonversi. Rekening aslinya tetap seperti semula.

### Apa yang terjadi jika saya menghapus rekening?
Transaksinya ikut terhapus. Anda diminta mengonfirmasi lebih dulu.

---

## Menyesuaikan sesuai keinginan (Pengaturan)

### Apa saja yang bisa saya ubah di Pengaturan?
Buka Pengaturan dengan tombol roda gigi di menu (tiga titik) di bagian atas dasbor.

| Pengaturan | Yang bisa Anda ubah |
|---|---|
| **Bahasa** | Bahasa mana pun di aplikasi, masing-masing ditampilkan dalam bahasanya sendiri dengan bendera, atau **Otomatis** untuk mengikuti ponsel Anda. Bahasa yang ditulis dari kanan ke kiri, seperti bahasa Arab, ditata dari kanan ke kiri. Tanggal dan jumlah mengikuti bahasa. |
| **Skema warna** | **Malam** (latar ungu plum gelap dengan warna cerah) atau **Siang** (latar terang yang lembut, mudah dibaca di siang hari). |
| **Ukuran tampilan** | Teks, grafik, dan tombol berukuran Kecil, Bawaan, Besar, atau Sangat besar. |
| **Tata letak dasbor** | Pindahkan bagian ke atas atau ke bawah, sembunyikan bagian yang tidak Anda pakai, atau **Atur ulang urutan**. Anda juga bisa menata ulang bagian langsung dari dasbor dengan tombol **Atur bagian**. |
| **Penanda kategori** | Tampilkan kategori sebagai warna, ikon, atau keduanya di chip, keterangan, tooltip, dan daftar transaksi. Grafik selalu memakai warna. |
| **Kategori Anda** | Tambah, ubah, atau hapus kategori Anda sendiri. |
| **Warna kategori** | Beri kategori mana pun warna baru, dari contoh warna, roda warna, atau kode warna. Perubahan berlaku di mana-mana, di kedua skema. Jika dua kategori menjadi sulit dibedakan, Anda diberi peringatan. **Atur ulang semua warna** mengembalikan warna bawaan. |
| **Rekening** | Ganti nama atau hapus rekening. |
| **Logo aplikasi** | Empat logo: Dompet waspada, Dial uang, Denyut WW, dan Lensa pengeluaran. Di ponsel, logo yang Anda pilih juga menjadi ikon layar beranda. Masing-masing tersedia berwarna dan monokrom. Ikon layar utama berubah setelah Anda keluar dari aplikasi. |
| **Kunci aplikasi** | Cara Anda membuka kunci aplikasi (lihat "Keamanan" di bawah). |
| **Data Anda** | **Hapus semua data saya** (lihat di bawah). |
| **Atur ulang aplikasi** | Mengembalikan semua pengaturan ke default dan menghapus kategori yang Anda tambahkan (isinya pindah ke kategori bawaan). Transaksi, rekening, dan target Anda tetap disimpan. |

Mata uang dunia mana pun bisa dipakai. Impor menetapkannya jika file menunjukkan mata uangnya (file OFX, kolom mata uang, mata uang di nama kolom atau format angka, atau simbol seperti € atau ₹ di samping jumlah). Anda juga bisa memilih **mata uang** di bawah **Gunakan data Anda sendiri** di dasbor. Jika sebuah impor memuat rekening koran dalam lebih dari satu mata uang, atau dalam mata uang yang berbeda dari data Anda, layar tinjauan menawarkan untuk mengonversinya: pilih mata uang yang dipakai dan masukkan kurs untuk masing-masing mata uang lainnya, misalnya kurs yang dipakai bank Anda. Kurs tidak dicari secara online. Mengonversi data Anda ke mata uang baru juga mengonversi anggaran dan target Anda, dan kurs terakhir yang Anda pakai ditawarkan lagi lain kali. Jika Anda memilih **Jangan konversi**, jumlah dalam setiap mata uang lain masuk ke rekeningnya sendiri, dalam mata uang tersebut, sehingga mata uang berbeda tidak pernah dijumlahkan. Anggaran dan target tetap dalam mata uang utama Anda.

### Kenapa warna kategorinya seperti itu?
Warna bawaan dipilih melalui pencarian komputer agar setiap kategori terlihat sebeda mungkin dari kategori lainnya, di kedua skema. Ini termasuk bagi orang dengan buta warna merah-hijau. Kategori juga memiliki ikon dan nama, sehingga Anda tidak pernah hanya bergantung pada warna.

---

## Mengekspor

### Bisakah saya mengeluarkan data saya dari Wallet Watch?
Bisa. Ketuk **Bagikan atau ekspor** lalu pilih:
- **Yang disertakan:** transaksi, grafik, dan target;
- **Formatnya:** laporan PDF, gambar (PNG), file CSV, buku kerja Excel, atau lembar kerja OpenDocument.

Di ponsel, Android menanyakan tempat menyimpan file. Untuk langsung mengirimnya ke aplikasi lain, seperti email atau aplikasi pesan, ketuk **Bagikan ke aplikasi**.

### Apakah file yang diekspor terlindungi?
**Tidak.** File yang diekspor adalah file biasa di mana pun Anda menyimpannya. File itu tidak dienkripsi dan tidak dilindungi kunci aplikasi. Perlakukan seperti rekening koran kertas: simpan di tempat aman, dan hapus jika sudah tidak diperlukan. Hal yang sama berlaku untuk file yang Anda bagikan: aplikasi penerimanya mendapat salinan biasa.

---

## Penyimpanan data dan privasi

### Di mana data saya disimpan?
Hanya di ponsel Anda, di dalam penyimpanan pribadi Wallet Watch sendiri, yang tidak bisa dibaca aplikasi lain. Wallet Watch tidak punya server, dan tidak ada yang pernah diunggah.

### Bisakah Wallet Watch mengirim data saya ke mana pun?
Tidak. Aplikasi ini tidak memiliki izin internet Android, sehingga Android sendiri memblokir setiap koneksi yang mungkin dicoba aplikasi. Sebagai pengaman kedua, halaman di dalam aplikasi memiliki kebijakan keamanan yang juga memblokir permintaan jaringan. Aplikasi memakai font bawaan ponsel Anda, dan pembaca PDF serta bendera bahasa sudah terpasang di dalam aplikasi, sehingga tidak ada yang diunduh saat Anda memakainya.

### Apakah data saya ikut dalam cadangan ponsel?
Tidak. Cadangan cloud dan transfer antarponsel dinonaktifkan untuk Wallet Watch, sehingga data Anda tidak bisa keluar dari ponsel melalui cadangan.

**Perlu diingat:** karena tidak ada cadangan, data Anda tidak disalin ke tempat lain. Jika ponsel Anda hilang atau direset, data itu hilang. Ekspor salinannya jika Anda menginginkannya, dan simpan dengan aman (lihat "Apakah file yang diekspor terlindungi?").

### Data apa yang disimpan Wallet Watch?
- **Data yang diimpor:** transaksi, rekening, kategori, anggaran, dan target Anda.
- **Pengaturan tampilan:** bahasa, skema, ukuran, tata letak, penanda, dan warna.

Keduanya disimpan dalam keadaan terenkripsi (lihat bagian berikutnya).

File rekening koran Anda sendiri tidak disimpan. Wallet Watch membaca transaksi dari file itu, dan file aslinya tetap di tempat Anda memilihnya.

### Apakah Wallet Watch mengumpulkan analitik atau menampilkan iklan?
Tidak. Tidak ada pelacakan, analitik, iklan, atau pelaporan kerusakan.

---

## Enkripsi

### Apakah data saya dienkripsi?
Ya. Semua yang disimpan Wallet Watch dienkripsi sebelum ditulis ke penyimpanan: transaksi, rekening, kategori, anggaran, target, dan pengaturan Anda.

### Bagaimana cara enkripsinya?
- **Sandinya:** AES-256-GCM, standar yang banyak dipakai. AES-256 menjaga kerahasiaan data. GCM juga mendeteksi apakah file yang tersimpan telah diutak-atik, sehingga data yang diubah ditolak alih-alih dimuat.
- **Kuncinya:** kunci data acak 256-bit, yang dibuat di ponsel Anda saat Anda menyiapkan kunci aplikasi.
  - Kunci ini tidak pernah disimpan apa adanya. Kunci ini terkunci oleh kode atau pola Anda dan oleh kunci layar ponsel, dan hanya ada di memori selama aplikasi tidak terkunci.
  - Kunci-kunci tersebut memakai kunci yang disimpan di Android Keystore, yang di sebagian besar ponsel didukung perangkat keras aman yang terpisah dari bagian sistem lainnya.
  - Kunci kode hanya bekerja saat ponsel tidak terkunci. Saat ponsel terkunci, data tidak bisa didekripsi, bahkan oleh Wallet Watch.
- **Keacakan baru untuk setiap penyimpanan:** setiap penyimpanan dienkripsi dengan nilai acak baru, sehingga menyimpan data yang sama dua kali tidak pernah menghasilkan file terenkripsi yang sama.

### Bisakah seseorang membaca data saya jika mereka menyalin file dari ponsel saya?
Tidak. Mereka hanya mendapat data terenkripsi. Tanpa kode, pola, atau kunci layar Anda, dan tanpa kunci yang tidak bisa dikeluarkan dari Keystore ponsel, data tidak bisa didekripsi.

### Apakah kode atau pola aplikasi saya disimpan?
Tidak pernah. Sebaliknya, kode atau pola itulah yang mengunci kunci data:
- kode atau pola pertama-tama diproses dengan PBKDF2-SHA256 dan salt acak, disetel agar setiap percobaan memakan sekitar 0,7 detik di ponsel Anda, sehingga menebak jadi lambat;
- hasilnya lalu disegel dengan HMAC-SHA256, memakai kunci kedua yang ada di Android Keystore dan tidak bisa diekspor.

Kunci data dikunci dengan hasil itu. Jadi tebakan hanya bisa dilakukan di ponsel Anda, satu percobaan lambat demi satu, dan tanpa kode atau pola yang benar kunci data tidak bisa dipulihkan, bahkan oleh orang yang menguasai ponsel sepenuhnya.

### Bagaimana buka kunci dengan sidik jari atau wajah tetap aman?
Perangkat keras aman ponsel Anda memeriksa sendiri sidik jari, wajah, atau kunci layar Anda, dan baru kemudian melepaskan kunci yang membuka data Anda, jadi memalsukan pesan "berhasil" di ponsel yang diutak-atik tidak cukup. Ponsel juga membatasi percobaan salah yang berulang. Jika Anda membuka kunci dengan sidik jari lalu menghapus kunci layar ponsel, Android menghapus kunci itu dan data tidak bisa dibuka lagi.

### Apa yang terjadi pada enkripsi saat saya menghapus data?
Menghapus data Anda dilakukan dalam dua langkah:
1. Setiap salinan file terenkripsi ditimpa dengan byte acak, lalu dihapus.
2. Kunci data diganti dengan yang baru.

Penyimpanan ponsel kadang masih menyimpan potongan lama setelah file ditimpa. Namun begitu kuncinya hilang, potongan yang tersisa tidak akan pernah bisa didekripsi. Jika Anda memilih mempertahankan pengaturan, pengaturan itu disimpan lagi dengan kunci yang benar-benar baru.

---

## Keamanan

### Bagaimana cara mengunci aplikasi?
Wallet Watch selalu terbuka dalam keadaan terkunci. Saat pertama kali memakainya, Anda memilih cara membukanya:
- **Sidik jari atau wajah**, dengan kunci layar ponsel sebagai cadangan;
- **Kode** khusus untuk Wallet Watch, 6 sampai 8 digit (kode mudah seperti 123456 ditolak);
- **Pola** khusus untuk Wallet Watch, menghubungkan setidaknya 6 titik.

Anda bisa mengubahnya nanti di **Pengaturan → Kunci aplikasi**. Anda akan diminta mengonfirmasi bahwa itu Anda lebih dulu.

### Kapan aplikasi terkunci lagi?
Segera setelah Anda meninggalkan aplikasi: berpindah aplikasi, ke layar beranda, atau mematikan layar. Aplikasi tetap tidak terkunci sebentar saat Anda memilih file untuk diimpor atau memilih tempat menyimpan ekspor. Hal yang sama berlaku selama daftar berbagi terbuka. Saat Anda menekan Kembali di dasbor, Anda ditanya apakah ingin **Keluar** dari aplikasi atau **Kunci**, yang membiarkannya tetap terbuka di balik kunci.

### Bagaimana jika seseorang terus menebak kode atau pola saya?
Setelah 5 kali salah, setiap percobaan salah berikutnya disertai waktu tunggu. Tunggu pertama 30 detik, dan setiap tunggu berikutnya berlipat dua, hingga sekitar 32 menit. Mengubah jam ponsel tidak memperpendek waktu tunggu. Setiap percobaan juga butuh kerja tambahan yang disengaja, jadi menebak tetap lambat bahkan bagi orang yang bisa menghindari waktu tunggu.

### Saya lupa kode atau pola saya. Sekarang bagaimana?
Ketuk **Lupa kode?** atau **Lupa pola?** di layar kunci:
- **Jika ponsel Anda memiliki kunci layar:** konfirmasi dengannya, lalu pilih cara baru untuk membuka kunci. Data Anda tetap ada.
- **Jika ponsel Anda tidak memiliki kunci layar:** satu-satunya cara masuk kembali adalah menghapus data pengeluaran Anda dan mulai lagi. Ini tidak bisa dibatalkan.

### Bisakah seseorang mengambil tangkapan layar keuangan saya?
Tidak. Tangkapan layar dan perekaman layar diblokir di dalam Wallet Watch, dan aplikasi tampil kosong di tampilan aplikasi terbaru. Wallet Watch juga menyembunyikan jendela mengambang aplikasi lain selama terbuka, sehingga jendela itu tidak bisa digambar di atasnya untuk menipu Anda agar mengetuk sesuatu.

### Bisakah aplikasi atau situs web lain masuk ke Wallet Watch?
Tidak. Hanya halaman bawaan Wallet Watch sendiri yang bisa berjalan di dalam aplikasi. Tautan ke halaman lain dan akses ke file lain diblokir. File yang Anda pilih untuk diimpor dibaca oleh kode aplikasi sendiri dan tidak oleh yang lain.

### Bagaimana cara menghapus semuanya?
Buka **Pengaturan → Data Anda → Hapus semua data saya**. Ini menghapus transaksi, rekening, kategori, dan target Anda secara permanen dan aman, seperti dijelaskan di "Apa yang terjadi pada enkripsi saat saya menghapus data?" Anda bisa mencentang **Atur ulang juga pengaturan saya** untuk menghapus skema, ukuran, tata letak, penanda, dan warna kategori juga. Ini tidak bisa dibatalkan.

Mencopot pemasangan Wallet Watch juga menghapus semua data dan kuncinya.

---

## Versi web

### Apakah ada versi yang berjalan di browser web?
Wallet Watch berawal sebagai halaman web, dan versi itu masih berfungsi di browser. Namun, perlindungan aplikasi ponsel tidak berlaku di sana:
- tidak ada kunci aplikasi;
- tidak ada enkripsi Keystore;
- tidak ada pemblokiran tangkapan layar.

Di browser, data Anda tetap di penyimpanan browser itu sendiri di komputer Anda dan tidak dikirim ke mana pun, tetapi tidak dienkripsi. Untuk data keuangan sungguhan, gunakan aplikasi Android.

---

## Mendapatkan bantuan

### Di mana saya bisa melihat perubahan di setiap versi?
Nomor versi ada di bagian bawah Pengaturan. Changelog di halaman GitHub proyek mencantumkan setiap perubahan di setiap versi.

### Apakah kode sumber Wallet Watch terbuka untuk umum?
Ya. Seluruh kode sumber ada di GitHub di bawah PolyForm Noncommercial License 1.0.0. Anda bebas memakai, mengubah, dan membagikannya untuk penggunaan pribadi, riset, dan tujuan nonkomersial lainnya, tetapi tidak untuk menjualnya atau menghasilkan uang darinya dengan cara lain. Aplikasi ini memakai dua pustaka pihak ketiga, keduanya terpasang di dalam aplikasi, yang tetap memakai lisensinya sendiri: pdf.js dari Mozilla (Apache License 2.0) untuk membaca PDF, dan flag-icons (MIT License) untuk bendera bahasa.
