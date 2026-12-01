import '../../models/materi.dart';

const materi5 = Materi(
  'Warna, Tipografi, Layout',
  id: 5,
  tujuan: [
    'Menjelaskan peran warna, tipografi, dan layout dalam menyampaikan pesan.',
    'Membedakan hue, saturasi, dan value serta jenis harmoni warna.',
    'Memilih kombinasi warna dengan kontras yang terbaca.',
    'Mengenali klasifikasi huruf serta mengatur hierarki teks.',
    'Menerapkan prinsip layout: hierarki, kontras, perataan, kedekatan, pengulangan, keseimbangan, dan ruang kosong.',
  ],
  bagian: [
    BagianMateri(
      'Tiga elemen yang bekerja bersama',
      'Warna membangun suasana dan menarik perhatian. Tipografi membuat pesan terbaca dan memberi karakter. Layout mengatur posisi semua elemen sehingga audiens tahu urutan membacanya.\n\nKetiganya harus mengikuti keyword dan pesan utama, bukan dipilih sendiri-sendiri.',
    ),
    BagianMateri(
      'Dasar warna',
      '• Hue: nama warnanya, misalnya merah atau biru.\n• Saturasi: kepekatan warna, dari kusam sampai menyala.\n• Value: terang atau gelapnya warna.\n\nWarna hangat (merah, oranye, kuning) cenderung terasa energik dan dekat. Warna dingin (biru, hijau, ungu) cenderung terasa tenang. Makna warna juga dipengaruhi budaya dan konteks, jadi tidak berlaku mutlak.',
    ),
    BagianMateri(
      'Harmoni warna',
      '• Monokromatik: satu hue dengan variasi terang gelap dan saturasi.\n• Analogus: warna yang bersebelahan pada roda warna, terasa selaras.\n• Komplementer: warna yang berseberangan pada roda warna, kontrasnya kuat.\n• Triadik: tiga warna berjarak sama pada roda warna.\n\nSebagai panduan awal, gunakan porsi 60% warna dominan, 30% warna pendukung, dan 10% warna aksen.',
    ),
    BagianMateri(
      'Kontras dan keterbacaan',
      'Teks harus berbeda jelas dengan latarnya, terutama dari sisi terang gelap. Teks kuning muda di atas putih sulit dibaca, sedangkan teks cokelat tua di atas krem jauh lebih jelas.\n\nJangan hanya mengandalkan warna untuk membedakan informasi, karena sebagian orang sulit membedakan warna tertentu. Tambahkan teks, ikon, atau bentuk.',
    ),
    BagianMateri(
      'Klasifikasi huruf',
      '• Serif: memiliki kait di ujung huruf, berkesan klasik atau formal.\n• Sans serif: tanpa kait, berkesan bersih dan modern.\n• Script: menyerupai tulisan tangan, cocok untuk aksen pendek.\n• Display atau dekoratif: berkarakter kuat, cocok untuk judul, kurang cocok untuk teks panjang.',
    ),
    BagianMateri(
      'Mengatur teks',
      '• Batasi sekitar dua jenis huruf dalam satu desain.\n• Bedakan judul, subjudul, dan isi lewat ukuran dan ketebalan.\n• Atur jarak antarbaris (leading) agar teks tidak berdempetan.\n• Perhatikan jarak antarhuruf (tracking), jangan terlalu rapat atau renggang.\n• Utamakan keterbacaan pada ukuran dan jarak pandang yang sebenarnya.',
    ),
    BagianMateri(
      'Prinsip layout',
      '• Hierarki: elemen terpenting paling menonjol.\n• Kontras: perbedaan yang jelas untuk memberi penekanan.\n• Perataan (alignment): elemen mengikuti garis yang sama.\n• Kedekatan (proximity): informasi yang berkaitan didekatkan.\n• Pengulangan (repetition): gaya yang sama diulang agar konsisten.\n• Keseimbangan: bobot visual tersebar, bisa simetris atau asimetris.\n• Ruang kosong (white space): memberi jeda agar mata bisa fokus.\n\nGrid, yaitu garis bantu berupa kolom dan baris, memudahkan penerapan prinsip tersebut.',
    ),
    BagianMateri(
      'Contoh kasus: poster kedai kopi lokal',
      'Keyword: hangat, tradisional, kebersamaan.\n\nWarna: krem sebagai dominan, cokelat tua sebagai pendukung dan warna teks, oranye bata sebagai aksen.\nHuruf: serif untuk judul, sans serif sederhana untuk isi.\nLayout: foto orang berkumpul sebagai fokus, judul di bagian atas, jam buka dan alamat dikelompokkan di bawah dengan perataan yang sama.',
      sorot: true,
    ),
    BagianMateri(
      'Kesalahan yang sering terjadi',
      '• Memakai terlalu banyak warna tanpa porsi yang jelas.\n• Kontras teks dan latar terlalu lemah.\n• Memakai huruf script atau dekoratif untuk paragraf panjang.\n• Mencampur banyak jenis huruf.\n• Meletakkan elemen tanpa perataan.\n• Mengisi semua ruang kosong sampai desain sesak.',
      sorot: true,
    ),
  ],
  ringkasan: [
    'Warna terdiri atas hue, saturasi, dan value.',
    'Harmoni warna: monokromatik, analogus, komplementer, dan triadik.',
    'Teks harus kontras dengan latar dan tidak hanya mengandalkan warna.',
    'Pilih huruf sesuai karakter dan keterbacaan, sekitar dua jenis saja.',
    'Layout mengatur urutan baca lewat hierarki, perataan, kedekatan, keseimbangan, dan ruang kosong.',
  ],
  latihan:
      '1. Susun palet tiga warna untuk satu keyword dan tentukan porsinya.\n2. Pilih huruf untuk judul dan isi, lalu jelaskan alasannya.\n3. Buat dua sketsa layout poster dan tandai urutan bacanya.',
);
