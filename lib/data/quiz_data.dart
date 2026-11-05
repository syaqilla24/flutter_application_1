import '../models/soal.dart';

/// Nilai minimal lulus. Ubah di sini kalau gurumu punya standar lain.
const nilaiLulusMateri = 70;
const nilaiLulusFinal = 75;

/// Bank soal quiz tiap materi (kunci = id materi).
const bankSoalMateri = <int, List<Soal>>{
  // Materi 1: Pengertian & Fungsi Design Brief
  1: [
    Soal(
      'Manakah pengertian design brief yang paling tepat?',
      [
        'Gambar sketsa awal dari sebuah desain',
        'Daftar harga dan biaya jasa desainer',
        'Dokumen tertulis yang menjelaskan apa yang dirancang, untuk siapa, dan untuk tujuan apa',
        'Laporan hasil penjualan produk milik klien',
      ],
      2,
      pembahasan:
          'Design brief adalah dokumen tertulis yang menjelaskan apa yang akan dirancang, untuk siapa, dan untuk tujuan apa. Sketsa, daftar harga, dan laporan penjualan bukan brief.',
    ),
    Soal(
      'Kapan design brief sebaiknya dibuat?',
      [
        'Sebelum proses mendesain dimulai',
        'Setelah desain selesai dicetak',
        'Saat klien menagih hasil akhir',
        'Setelah desain dipublikasikan',
      ],
      0,
      pembahasan:
          'Brief dibuat sebelum mendesain supaya menjadi pegangan sejak awal. Jika dibuat setelah desain jadi, brief tidak bisa lagi mengarahkan keputusan desain.',
    ),
    Soal(
      'Siapa saja yang menyusun design brief?',
      [
        'Klien dan desainer bersama-sama',
        'Hanya audiens yang akan melihat desain',
        'Hanya percetakan',
        'Hanya desainer tanpa melibatkan klien',
      ],
      0,
      pembahasan:
          'Brief dibuat bersama oleh klien, yang paling tahu kebutuhan dan batasannya, dan desainer, yang menerjemahkannya menjadi solusi visual. Audiens tidak menulis brief, tetapi kebutuhannya dipikirkan di dalamnya.',
    ),
    Soal(
      'Apakah design brief harus berlembar-lembar?',
      [
        'Tidak, brief bisa satu halaman asalkan jelas dan bisa dijadikan pegangan',
        'Ya, minimal sepuluh halaman agar terlihat profesional',
        'Ya, supaya semua detail desain sudah tertulis',
        'Tidak, brief cukup disampaikan secara lisan',
      ],
      0,
      pembahasan:
          'Panjang brief tidak menentukan kualitasnya. Brief satu halaman sudah cukup asalkan jelas. Brief juga perlu tertulis, bukan hanya lisan, agar bisa dibaca ulang.',
    ),
    Soal(
      'Fungsi design brief yang paling berkaitan dengan mencegah salah paham antara klien dan desainer adalah ...',
      [
        'Menentukan harga cetak',
        'Menyamakan pemahaman',
        'Memilih jenis huruf',
        'Menambah jumlah revisi',
      ],
      1,
      pembahasan:
          'Brief membuat klien dan desainer memegang gambaran yang sama tentang apa yang akan dibuat, sehingga salah paham bisa dicegah sejak awal.',
    ),
    Soal(
      'Di tengah pengerjaan, klien meminta tambahan lima desain di luar kesepakatan awal. Fungsi brief yang membantu desainer menanggapinya adalah ...',
      [
        'Menentukan target audiens',
        'Menentukan warna utama',
        'Membatasi ruang lingkup pekerjaan',
        'Memilih media sosial',
      ],
      2,
      pembahasan:
          'Brief mencatat apa yang termasuk dalam pekerjaan. Permintaan di luar itu bisa dibicarakan ulang, misalnya soal waktu dan biaya tambahan.',
    ),
    Soal(
      'Hasil desain sebaiknya dinilai berdasarkan apa?',
      [
        'Selera pribadi orang yang paling senior',
        'Kesesuaiannya dengan brief',
        'Jumlah warna yang dipakai',
        'Seberapa rumit desainnya',
      ],
      1,
      pembahasan:
          'Brief menjadi tolok ukur evaluasi. Penilaian didasarkan pada tujuan dan kebutuhan yang sudah disepakati, bukan selera pribadi.',
    ),
    Soal(
      'Manakah yang BUKAN komponen utama design brief?',
      [
        'Tujuan desain',
        'Target audiens',
        'Batasan seperti anggaran dan waktu',
        'Merek laptop yang dipakai desainer',
      ],
      3,
      pembahasan:
          'Komponen utama brief meliputi latar belakang, tujuan, target audiens, pesan utama, media dan output, batasan, serta informasi pendukung. Merek laptop tidak memengaruhi arah desain.',
    ),
    Soal(
      'Satu gagasan inti yang harus diingat audiens setelah melihat desain disebut ...',
      [
        'Output',
        'Batasan',
        'Latar belakang',
        'Pesan utama',
      ],
      3,
      pembahasan:
          'Pesan utama adalah gagasan inti yang ingin diingat audiens. Output adalah bentuk akhir desain, batasan adalah ketentuan seperti anggaran, dan latar belakang menjelaskan siapa klien dan masalahnya.',
    ),
    Soal(
      'Poster ukuran A3 atau unggahan feed Instagram termasuk komponen brief yang mana?',
      [
        'Latar belakang',
        'Media dan output',
        'Pesan utama',
        'Target audiens',
      ],
      1,
      pembahasan:
          'Ukuran dan jenis media menjelaskan bentuk akhir desain, sehingga masuk komponen media dan output.',
    ),
    Soal(
      'Anggaran cetak yang terbatas dan tenggat tiga hari termasuk komponen brief yang mana?',
      [
        'Informasi pendukung',
        'Tujuan desain',
        'Batasan',
        'Pesan utama',
      ],
      2,
      pembahasan:
          'Anggaran, waktu pengerjaan, ukuran, serta hal yang wajib atau dilarang dicantumkan termasuk batasan.',
    ),
    Soal(
      'Logo, alamat, harga, dan nomor kontak yang wajib dicantumkan di desain termasuk komponen ...',
      [
        'Informasi pendukung',
        'Target audiens',
        'Latar belakang',
        'Pesan utama',
      ],
      0,
      pembahasan:
          'Data yang harus tampil di desain, seperti nama, logo, harga, kontak, dan jadwal, dikelompokkan sebagai informasi pendukung.',
    ),
    Soal(
      'Manakah contoh tujuan desain yang jelas?',
      [
        'Membuat desain yang bagus',
        'Memakai warna favorit klien',
        'Mengajak pelajar datang ke pembukaan kedai',
        'Menggunakan huruf yang unik',
      ],
      2,
      pembahasan:
          'Tujuan desain adalah hasil yang ingin dicapai, misalnya mengajak, menginformasikan, atau memperkenalkan, dan bisa diuji. Kata “bagus” tidak terukur, sedangkan warna dan huruf adalah keputusan visual, bukan tujuan.',
    ),
    Soal(
      'Dalam hubungannya dengan brief, audiens adalah ...',
      [
        'Pihak yang akan melihat dan menggunakan hasil desain',
        'Penulis utama brief',
        'Penyedia anggaran',
        'Pihak yang mencetak desain',
      ],
      0,
      pembahasan:
          'Audiens tidak menulis brief, tetapi kebutuhan dan kebiasaannya harus dipikirkan di dalamnya, karena merekalah yang akan melihat hasil desain.',
    ),
    Soal(
      'Mengapa kata “menarik” kurang baik dijadikan ukuran dalam brief?',
      [
        'Karena terlalu panjang',
        'Karena hanya boleh dipakai oleh klien',
        'Karena tidak ada dalam kamus',
        'Karena setiap orang menilai “menarik” secara berbeda sehingga tidak bisa diuji',
      ],
      3,
      pembahasan:
          'Kata seperti “menarik”, “bagus”, atau “modern” ditafsirkan berbeda oleh setiap orang sehingga tidak bisa dipakai sebagai ukuran. Brief yang baik memakai ukuran yang bisa diuji.',
    ),
    Soal(
      'Seorang desainer membuat poster bergaya mewah berwarna emas untuk kedai bakso yang pelanggannya pelajar, tanpa membaca brief. Poster ditolak klien. Penyebab paling mendasar adalah ...',
      [
        'Percetakan salah mencetak warna',
        'Ukuran posternya terlalu besar',
        'Desainer bekerja berdasarkan asumsi karena tidak berpegang pada brief',
        'Klien sedang tidak ingin berpromosi',
      ],
      2,
      pembahasan:
          'Tanpa brief, desainer menebak audiens dan tujuan. Padahal brief menyebut pelajar dan harga murah, sehingga arah visual seharusnya cerah dan sederhana, bukan mewah.',
    ),
    Soal(
      'Klien hanya berkata, “Buatkan logo yang bagus dan modern ya.” Langkah paling tepat bagi desainer sebelum mulai mendesain adalah ...',
      [
        'Langsung membuat tiga versi logo',
        'Bertanya tentang tujuan, audiens, dan batasan untuk melengkapi brief',
        'Mencari tren logo terbaru',
        'Menolak pekerjaan itu',
      ],
      1,
      pembahasan:
          'Brief yang kabur perlu dilengkapi lebih dulu dengan bertanya kepada klien. Menebak atau langsung mendesain berisiko menghasilkan desain yang tidak sesuai.',
    ),
    Soal(
      'Sebuah brief berbunyi: “Buatkan poster promosi Toko Kue Lestari, ukuran A3, anggaran maksimal 200 ribu.” Komponen penting yang paling jelas belum ada adalah ...',
      [
        'Target audiens dan pesan utama',
        'Ukuran poster',
        'Anggaran',
        'Nama klien',
      ],
      0,
      pembahasan:
          'Ukuran, anggaran, dan nama klien sudah ada. Yang belum jelas adalah siapa yang dituju dan apa yang ingin disampaikan, padahal keduanya mengarahkan gaya visual dan isi poster.',
    ),
    Soal(
      'Dua teman menilai desain yang sama: satu bilang “kurang bagus”, satu lagi bilang “sudah bagus”. Cara paling adil untuk memutuskannya adalah ...',
      [
        'Memilih pendapat yang mendapat suara lebih banyak',
        'Meminta desainer lain yang memilih',
        'Menunggu sampai klien menyukainya',
        'Membandingkan hasil desain dengan tujuan dan pesan utama di brief',
      ],
      3,
      pembahasan:
          'Brief adalah tolok ukur bersama. Penilaian “bagus” atau “kurang bagus” baru berarti kalau dikaitkan dengan tujuan dan pesan utama yang sudah disepakati.',
    ),
    Soal(
      'Brief menyebut output satu poster A3. Klien lalu meminta tambahan banner, kartu nama, dan spanduk tanpa biaya tambahan. Brief membantu desainer karena ...',
      [
        'Brief mencatat ruang lingkup awal sehingga permintaan tambahan bisa dibicarakan ulang',
        'Brief mewajibkan desainer menerima semua permintaan',
        'Brief hanya mengatur pilihan warna',
        'Brief tidak bisa dipakai dalam situasi seperti ini',
      ],
      0,
      pembahasan:
          'Salah satu fungsi brief adalah membatasi ruang lingkup. Karena awalnya hanya satu poster, permintaan tambahan dapat dinegosiasikan.',
    ),
    Soal(
      'Manakah brief yang paling jelas?',
      [
        'Buatkan flyer yang keren untuk acara kami.',
        'Tolong bikin sesuatu yang modern untuk promosi.',
        'Buat desain bagus untuk toko saya, terserah kamu.',
        'Buat flyer A5 untuk bazar buku sekolah tanggal 14 Mei agar siswa SMP datang. Wajib memuat lokasi dan maksimal dua warna.',
      ],
      3,
      pembahasan:
          'Pilihan yang benar memuat tujuan, audiens, media dan ukuran, informasi wajib, serta batasan. Pilihan lain memakai kata yang tidak terukur dan tidak memberi arah.',
    ),
    Soal(
      'Urutan empat tahap project di BriefUp yang benar adalah ...',
      [
        'Concept Planner, Analisis Brief, Checklist, Design Reasoning',
        'Checklist, Analisis Brief, Concept Planner, Design Reasoning',
        'Analisis Brief, Concept Planner, Design Reasoning, Checklist',
        'Design Reasoning, Concept Planner, Analisis Brief, Checklist',
      ],
      2,
      pembahasan:
          'Project dimulai dari memahami brief (Analisis Brief), menyusun arah konsep (Concept Planner), menjelaskan alasan pilihan (Design Reasoning), lalu memeriksa kesesuaian (Checklist).',
    ),
    Soal(
      'Seorang desainer berkata, “Brief itu hanya formalitas, yang penting saya langsung mendesain supaya cepat selesai.” Kesalahan pernyataan ini adalah ...',
      [
        'Brief seharusnya baru dibuat setelah desain jadi',
        'Tanpa brief, desain berisiko tidak sesuai kebutuhan sehingga revisi besar justru memakan waktu lebih lama',
        'Desainer tidak boleh bekerja dengan cepat',
        'Brief hanya berguna bagi klien, bukan bagi desainer',
      ],
      1,
      pembahasan:
          'Brief menghemat waktu dan biaya karena mencegah salah arah. Mendesain tanpa brief tampak cepat, tetapi sering berakhir dengan revisi besar atau desain yang harus dibuat ulang.',
    ),
    Soal(
      'Sebuah brief mencantumkan lima tujuan sekaligus: menjual produk, memperkenalkan merek, merekrut karyawan, mengumumkan lomba, dan mengajak donasi dalam satu poster. Masalah utamanya adalah ...',
      [
        'Posternya terlalu kecil',
        'Warnanya terlalu sedikit',
        'Nama klien tidak dicantumkan',
        'Terlalu banyak tujuan sehingga pesan desain tidak fokus',
      ],
      3,
      pembahasan:
          'Satu desain sebaiknya punya tujuan yang fokus. Banyak tujuan membuat pesan utama kabur dan audiens bingung apa yang harus diingat.',
    ),
    Soal(
      'Seorang desainer menerima brief singkat yang belum memuat target audiens, lalu menebak sendiri audiensnya dan langsung bekerja. Kesalahan yang dilakukan adalah ...',
      [
        'Tidak memakai perangkat lunak terbaru',
        'Tidak bertanya kepada klien untuk melengkapi informasi yang kurang',
        'Terlalu cepat menyelesaikan pekerjaan',
        'Terlalu banyak bertanya kepada klien',
      ],
      1,
      pembahasan:
          'Kalau brief belum jelas, desainer perlu bertanya sebelum mulai. Menebak audiens berarti kembali bekerja berdasarkan asumsi, hal yang justru ingin dicegah oleh brief.',
    ),
  ],
};
