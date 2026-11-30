import '../../models/materi.dart';

const materi2 = Materi(
  'Target Audiens',
  id: 2,
  tujuan: [
    'Menjelaskan pengertian target audiens dan alasan desain perlu menyasar kelompok tertentu.',
    'Membedakan target audiens yang jelas dengan sasaran yang terlalu umum.',
    'Mengidentifikasi aspek demografis, psikografis, dan perilaku audiens.',
    'Menyesuaikan bahasa, gaya visual, dan media dengan audiens.',
    'Menyusun profil singkat audiens dari sebuah brief.',
  ],
  bagian: [
    BagianMateri(
      'Apa itu target audiens?',
      'Target audiens adalah kelompok orang yang menjadi sasaran utama sebuah desain. Mengenalnya berarti memahami siapa mereka, apa yang mereka butuhkan, bagaimana kebiasaan mereka, dan di mana mereka biasa menemukan informasi.\n\nDesain tidak bisa menyenangkan semua orang sekaligus. Jawaban “semua orang” atau “masyarakat umum” sebenarnya bukan target audiens, karena tidak memberi arah. Semakin jelas audiensnya, semakin mudah memilih bahasa, gaya visual, dan media yang tepat.',
    ),
    BagianMateri(
      'Mengapa target audiens penting?',
      'Audiens menentukan hampir semua keputusan desain:\n\n• Bahasa: santai untuk remaja, sopan dan lugas untuk orang tua atau pekerja kantoran.\n• Gaya visual: warna, ilustrasi, dan huruf yang sesuai dengan selera kelompok itu.\n• Media: unggahan Instagram, poster di sekolah, brosur, atau spanduk, tergantung tempat audiens biasa melihat informasi.\n• Ukuran dan keterbacaan: huruf yang lebih besar dan kontras tinggi untuk audiens lanjut usia.\n• Nada pesan: ceria, tenang, tegas, atau meyakinkan.\n\nTanpa audiens yang jelas, desain mudah salah sasaran dan biaya cetak maupun waktu terbuang.',
    ),
    BagianMateri(
      'Tiga aspek untuk mengenali audiens',
      '1. Demografis: data dasar seperti usia, pekerjaan atau tingkat pendidikan, wilayah tempat tinggal, dan kisaran penghasilan.\n2. Psikografis: minat, gaya hidup, nilai yang dipegang, dan hal yang mereka sukai atau pedulikan.\n3. Perilaku: kebiasaan mencari informasi, media yang sering dipakai, waktu aktif, dan cara mereka mengambil keputusan.\n\nContoh: “remaja usia 13 sampai 17 tahun yang hobi gim dan aktif di TikTok”. Usia adalah aspek demografis, hobi gim adalah psikografis, dan aktif di TikTok adalah perilaku.\n\nCatatan: hindari stereotip. Menulis “perempuan” atau “laki-laki” saja belum menjelaskan kebutuhan siapa pun. Fokuslah pada kebutuhan, minat, dan kebiasaan yang nyata.',
    ),
    BagianMateri(
      'Audiens utama dan audiens pendukung',
      'Audiens utama adalah kelompok yang menjadi sasaran langsung pesan desain. Audiens pendukung adalah pihak yang tidak dituju langsung, tetapi memengaruhi keputusan audiens utama.\n\nContoh: pada promosi les tambahan untuk anak SMP, siswa SMP adalah audiens utama, sedangkan orang tua adalah audiens pendukung karena merekalah yang sering mengambil keputusan membayar. Desain yang baik tetap berbicara kepada audiens utama, tetapi memperhatikan hal yang penting bagi audiens pendukung.',
    ),
    BagianMateri(
      'Menyesuaikan desain dengan audiens',
      'Audiens remaja yang aktif di media sosial: bahasa santai, warna cerah, tata letak dinamis, dan format unggahan atau story.\n\nAudiens pekerja kantoran yang sibuk: pesan singkat dan langsung ke inti, informasi penting terlihat dalam hitungan detik.\n\nAudiens lanjut usia: huruf besar, kontras jelas, kalimat sederhana, dan tidak terlalu banyak ornamen.\n\nAudiens anak-anak: ilustrasi ceria, warna cerah, dan kata yang mudah dipahami.\n\nPrinsipnya bukan menebak selera, melainkan mencocokkan cara berkomunikasi dengan kebiasaan dan kebutuhan kelompok itu.',
    ),
    BagianMateri(
      'Perbandingan: audiens kabur dan audiens jelas',
      'Audiens kabur:\n“Anak muda” atau “siapa saja yang tertarik”.\n\nAudiens jelas:\n“Siswa SMP usia 12 sampai 15 tahun yang tinggal di sekitar sekolah, aktif di Instagram, dan menyukai kegiatan seni. Keputusan ikut acara sering dipengaruhi izin orang tua.”\n\nRumusan kedua langsung memberi arah: media yang dipakai (Instagram dan poster sekolah), gaya bahasa (santai tetapi sopan), warna (cerah), serta perlunya informasi yang menenangkan orang tua.',
      sorot: true,
    ),
    BagianMateri(
      'Contoh kasus: satu acara, dua audiens',
      'Sekolah mengadakan pentas seni. Untuk siswa SMP, promosinya berupa poster cerah dan unggahan Instagram dengan bahasa santai dan foto kegiatan teman-teman mereka. Untuk orang tua siswa, promosinya berupa undangan yang rapi dan jelas, dengan bahasa sopan, huruf mudah dibaca, serta informasi waktu, tempat, dan tiket yang ditonjolkan.\n\nAcaranya sama, tetapi audiens berbeda sehingga bahasa, gaya visual, dan medianya juga berbeda.',
      sorot: true,
    ),
    BagianMateri(
      'Langkah menyusun profil audiens',
      'Pada tahap Analisis Brief di BriefUp, kamu menuliskan target audiens. Langkahnya:\n\n1. Baca brief dan catat semua informasi tentang audiens yang sudah tertulis.\n2. Tulis aspek demografis: usia, pekerjaan atau pendidikan, wilayah.\n3. Tulis aspek psikografis: minat, gaya hidup, hal yang mereka pedulikan.\n4. Tulis aspek perilaku: media yang dipakai, waktu aktif, cara mengambil keputusan.\n5. Rangkum dalam satu kalimat yang jelas dan bisa dipakai sebagai pegangan.\n\nJika brief belum memberi cukup informasi, tanyakan kepada klien atau lakukan pengamatan sederhana, jangan mengandalkan tebakan.',
    ),
    BagianMateri(
      'Kesalahan yang sering terjadi',
      '• Menjawab “semua orang” atau “masyarakat umum”.\n• Memakai stereotip, misalnya menganggap semua perempuan menyukai warna merah muda.\n• Mendesain sesuai selera pribadi, bukan selera audiens.\n• Memilih media yang tidak dipakai audiens.\n• Melupakan audiens pendukung yang memengaruhi keputusan.\n• Menebak audiens tanpa dasar dari brief atau pengamatan.',
    ),
  ],
  ringkasan: [
    'Target audiens adalah kelompok tertentu yang menjadi sasaran utama desain, bukan “semua orang”.',
    'Audiens dikenali lewat tiga aspek: demografis, psikografis, dan perilaku.',
    'Audiens utama adalah sasaran langsung, audiens pendukung memengaruhi keputusan audiens utama.',
    'Audiens menentukan bahasa, gaya visual, media, dan keterbacaan desain.',
    'Jika informasi audiens kurang, tanyakan kepada klien, jangan menebak.',
  ],
  latihan:
      '1. Tuliskan target audiens untuk promosi makanan ringan: usia, kebiasaan, dan media yang mereka gunakan.\n2. Dari rumusan audiensmu, sebutkan mana yang termasuk demografis, psikografis, dan perilaku.\n3. Ubah satu rumusan kabur, misalnya “anak muda”, menjadi rumusan yang jelas.',
);
