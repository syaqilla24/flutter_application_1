import '../models/cek_soal.dart';

/// Soal Cek Cepat: 3 soal per materi (kunci = id materi).
/// Siswa harus menjawab semuanya benar sebelum quiz materi terbuka.
const bankCekCepat = <int, List<CekSoal>>{
  1: <CekSoal>[
    CekSoal(
      'Menurut materi, kapan design brief dibuat?',
      [
        'Setelah desain selesai dicetak',
        'Saat klien menolak hasil pertama',
        'Sebelum proses mendesain dimulai',
        'Ketika desainer mulai memilih warna',
      ],
      2,
      bagian: 'Apa itu design brief?',
      pembahasan:
          'Brief dibuat bersama oleh klien dan desainer sebelum proses mendesain dimulai, supaya kebutuhan yang masih samar menjadi informasi tertulis.',
    ),
    CekSoal(
      'Desainer bingung memilih gaya visual di tengah pengerjaan. Fungsi brief yang paling terpakai pada situasi ini adalah ...',
      [
        'Mengarahkan keputusan desain saat bimbang',
        'Membatasi ruang lingkup pekerjaan tambahan',
        'Menghemat biaya cetak karena kertas lebih kecil',
        'Menggantikan tugas menilai hasil akhir',
      ],
      0,
      bagian: 'Mengapa design brief diperlukan?',
      pembahasan:
          'Saat bingung memilih warna atau gaya, desainer kembali ke brief. Itulah fungsi brief sebagai pengarah keputusan desain.',
    ),
    CekSoal(
      'Manakah yang termasuk brief yang jelas?',
      [
        'Buatkan poster yang bagus dan menarik untuk kedai saya supaya ramai pengunjung',
        'Pokoknya bikin desain modern dulu, nanti kita lihat hasilnya bersama',
        'Desain yang disukai semua orang di kota ini tanpa kecuali',
        'Poster A3 untuk pelajar sekitar SMP agar datang ke pembukaan 12 Maret',
      ],
      3,
      bagian: 'Perbandingan: brief kabur dan brief jelas',
      pembahasan:
          'Brief jelas menyebut audiens, tujuan, ukuran, dan batasan. Kata seperti "bagus" dan "menarik" tidak bisa dijadikan ukuran.',
    ),
  ],
  2: <CekSoal>[
    CekSoal(
      'Manakah rumusan target audiens yang paling jelas?',
      [
        'Masyarakat umum yang tertarik pada acaranya',
        'Siswa SMP usia 12–15 tahun yang aktif di Instagram',
        'Siapa saja yang tertarik dengan acaranya',
        'Anak muda yang suka hal-hal seru, kekinian, dan baru',
      ],
      1,
      bagian: 'Apa itu target audiens?',
      pembahasan:
          'Target audiens harus berupa kelompok tertentu. "Masyarakat umum" dan "anak muda" tidak memberi arah.',
    ),
    CekSoal(
      '"Aktif di TikTok setiap malam" termasuk aspek audiens yang mana?',
      [
        'Demografis',
        'Psikografis',
        'Pesan utama',
        'Perilaku',
      ],
      3,
      bagian: 'Tiga aspek untuk mengenali audiens',
      pembahasan:
          'Kebiasaan memakai media dan waktu aktif termasuk perilaku. Demografis berisi data dasar seperti usia, sedangkan psikografis berisi minat dan gaya hidup.',
    ),
    CekSoal(
      'Pada promosi les untuk anak SMP, siapa audiens pendukungnya dan mengapa?',
      [
        'Orang tua, karena mereka sering memutuskan pembayaran',
        'Guru, karena mereka menyusun jadwal pelajaran di sekolah',
        'Teman sekelas, karena mereka duduk berdekatan di kelas',
        'Siswa SMP, karena mereka adalah sasaran langsung pesan',
      ],
      0,
      bagian: 'Audiens utama dan audiens pendukung',
      pembahasan:
          'Audiens pendukung tidak dituju langsung, tetapi memengaruhi keputusan audiens utama. Siswa SMP adalah audiens utamanya.',
    ),
  ],
  3: <CekSoal>[
    CekSoal(
      'Pernyataan yang tepat tentang tujuan desain dan pesan utama adalah ...',
      [
        'Tujuan menjawab "mengapa dibuat", pesan utama menjawab "apa yang disampaikan"',
        'Tujuan dan pesan utama sebenarnya sama saja, hanya berbeda istilah penyebutan',
        'Tujuan menjawab "apa yang disampaikan", pesan utama menjawab "mengapa dibuat"',
        'Pesan utama boleh berupa daftar panjang, tujuan harus satu kalimat singkat',
      ],
      0,
      bagian: 'Tujuan desain dan pesan utama: apa bedanya?',
      pembahasan:
          'Tujuan menentukan arah, sedangkan pesan utama adalah isi yang dipilih untuk mencapai tujuan itu.',
    ),
    CekSoal(
      'Manakah tujuan desain yang spesifik dan bisa diuji?',
      [
        'Agar poster lingkungan terlihat meriah dan menarik bagi seluruh warga kompleks',
        'Membuat desain yang tampak profesional, modern, dan layak dipajang di mana saja',
        'Agar warga kompleks memilah sampah organik mulai Senin lewat poster di pos RT',
        'Agar semua orang peduli lingkungan dan tertarik membaca posternya',
      ],
      2,
      bagian: 'Merumuskan tujuan desain yang baik',
      pembahasan:
          'Tujuan yang baik menyebut audiens, hal yang diharapkan terjadi, dan media. Dengan begitu hasilnya bisa diperiksa.',
    ),
    CekSoal(
      'Bagian mana yang seharusnya paling menonjol pada sebuah desain?',
      [
        'Alamat dan nomor kontak panitia',
        'Pesan utama, biasanya berupa judul',
        'Logo lembaga penyelenggara acara',
        'Catatan kecil berisi syarat tambahan',
      ],
      1,
      bagian: 'Hierarki informasi',
      pembahasan:
          'Informasi utama adalah pesan utama yang harus langsung terlihat. Alamat, kontak, dan logo termasuk informasi pelengkap.',
    ),
  ],
  4: <CekSoal>[
    CekSoal(
      'Mengapa tahap melebar dan tahap mengerucut dalam brainstorming sebaiknya dipisahkan?',
      [
        'Agar jumlah ide yang terkumpul menjadi lebih sedikit',
        'Agar desainer tidak perlu lagi membaca isi brief',
        'Agar keyword bisa ditulis lebih panjang dan rinci',
        'Agar ide tidak langsung dikritik saat baru muncul',
      ],
      3,
      bagian: 'Dua tahap: melebar lalu mengerucut',
      pembahasan:
          'Kalau ide langsung dikritik, aliran ide mudah terhenti. Karena itu penilaian ditunda sampai tahap mengerucut.',
    ),
    CekSoal(
      'Berapa jumlah keyword utama yang dianjurkan, dan mengapa?',
      [
        'Sebanyak mungkin, supaya semua ide terwakili',
        'Sekitar tiga, supaya arah konsep tetap fokus',
        'Hanya satu, karena dua keyword pasti bertentangan',
        'Tidak dibatasi, asalkan terdengar keren dan menarik',
      ],
      1,
      bagian: 'Memilih keyword',
      pembahasan:
          'Terlalu banyak keyword membuat arah konsep kabur. Sekitar tiga keyword utama sudah cukup memberi arah.',
    ),
    CekSoal(
      'Keyword "hangat" paling tepat diterjemahkan menjadi ...',
      [
        'Biru dingin dengan latar putih polos dan huruf tipis',
        'Hitam pekat dengan garis tajam dan sudut-sudut lancip',
        'Warna cokelat dan oranye, foto dengan cahaya lembut',
        'Warna neon terang dengan efek berkilau dan bergerak',
      ],
      2,
      bagian: 'Dari keyword ke arah visual',
      pembahasan:
          'Keyword perlu diterjemahkan menjadi pilihan nyata, misalnya warna dan cahaya yang memberi kesan hangat.',
    ),
  ],
  5: <CekSoal>[
    CekSoal(
      'Panduan 60-30-10 membagi porsi warna menjadi ...',
      [
        '60% warna aksen, 30% warna dominan, 10% warna pendukung',
        'Tiga warna dengan porsi sama, masing-masing sepertiga',
        '60% warna dominan, 30% warna pendukung, 10% warna aksen',
        '60% teks, 30% foto, 10% logo',
      ],
      2,
      bagian: 'Harmoni warna',
      pembahasan:
          'Warna dominan paling luas, pendukung mengisi sebagian, dan aksen dipakai sedikit untuk menarik perhatian.',
    ),
    CekSoal(
      'Perbedaan utama huruf serif dan sans serif adalah ...',
      [
        'Serif memiliki kait di ujung huruf, sans serif tidak',
        'Sans serif memiliki kait di ujung huruf, serif tidak',
        'Serif hanya dipakai untuk judul, sans serif untuk isi',
        'Serif selalu lebih tebal daripada sans serif',
      ],
      0,
      bagian: 'Klasifikasi huruf',
      pembahasan:
          'Serif memiliki kait kecil pada ujung guratan dan berkesan klasik. Sans serif tanpa kait dan berkesan bersih.',
    ),
    CekSoal(
      'Informasi tanggal, jam, dan tempat yang saling berkaitan sebaiknya ...',
      [
        'Disebar di keempat sudut supaya tampak seimbang',
        'Dibuat dengan perataan berbeda-beda agar menarik',
        'Diberi warna berbeda tanpa pengelompokan apa pun',
        'Didekatkan dan dikelompokkan menjadi satu bagian',
      ],
      3,
      bagian: 'Prinsip layout',
      pembahasan:
          'Prinsip kedekatan (proximity) menyatukan informasi yang berkaitan agar terbaca sebagai satu kelompok.',
    ),
  ],
  6: <CekSoal>[
    CekSoal(
      'Manakah alasan desain yang berbasis brief, bukan selera pribadi?',
      [
        '"Saya pakai ungu karena itu adalah warna kesukaan saya sejak dulu."',
        '"Saya pakai cokelat dan oranye untuk kesan hangat sesuai brief."',
        '"Saya pakai efek ini karena baru saja belajar membuatnya kemarin."',
        '"Saya pakai huruf ini karena sedang tren di media sosial."',
      ],
      1,
      bagian: 'Selera atau alasan desain?',
      pembahasan:
          'Selera boleh menjadi pemantik ide, tetapi keputusan akhir perlu bisa dipertanggungjawabkan dengan brief.',
    ),
    CekSoal(
      'Untuk membuktikan dampak keputusan desain yang penting, cara yang dianjurkan adalah ...',
      [
        'Mengujinya pada sesama desainer saja',
        'Menulis klaim yang tegas agar terdengar meyakinkan',
        'Menunggu klien mengomentari hasil akhir',
        'Mengujinya pada beberapa orang dari target audiens',
      ],
      3,
      bagian: 'Menjaga alasan tetap jujur',
      pembahasan:
          'Hindari klaim yang tidak bisa dibuktikan. Uji pada audiens, misalnya dengan menanyakan informasi apa yang mereka tangkap.',
    ),
    CekSoal(
      'Saat menerima masukan terhadap desain, langkah yang tepat adalah ...',
      [
        'Menanyakan bagian yang tidak tersampaikan, lalu cek brief',
        'Langsung mengubah semua elemen sesuai masukan yang diterima',
        'Membela desain karena sudah terlanjur dikerjakan dengan lama',
        'Mengganti isi brief supaya cocok dengan desain yang sudah jadi',
      ],
      0,
      bagian: 'Menerima masukan dan merevisi',
      pembahasan:
          'Masukan dibandingkan dengan brief. Kalau tujuan belum tercapai, elemen direvisi dan alasannya diperbarui.',
    ),
  ],
};
