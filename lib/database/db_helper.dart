import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DBHelper {
  static Future<void> resetDatabase() async {
    final dbPath = await getDatabasesPath();
    await deleteDatabase(join(dbPath, 'smartlibrary.db'));
  }

  static Future<Database> database() async {
    final dbPath = await getDatabasesPath();

    return openDatabase(
      join(dbPath, 'smartlibrary.db'),
      version: 9,

      onCreate: (db, version) async {
        // TABEL USERS
        await db.execute('''
        CREATE TABLE users(
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          username TEXT UNIQUE,
          email TEXT,
          password TEXT,
          role TEXT
        )
      ''');

        // ADMIN DEFAULT
        await db.insert('users', {
          'username': 'admin',
          'email': 'admin@gmail.com',
          'password': 'admin123',
          'role': 'admin',
        });

        // TABEL BOOKS
        await db.execute('''
        CREATE TABLE books(
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          title TEXT,
          author TEXT,
          category TEXT,
          stock INTEGER,
          year TEXT,
          publisher TEXT,
          description TEXT,
          language TEXT,
          pages TEXT,
          isbn TEXT,
          image TEXT
        )
      ''');

        await db.execute('''
          CREATE TABLE peminjaman(
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          nama TEXT,
          judul_buku TEXT,
          penulis TEXT,
          gambar TEXT,
          tanggal_pinjam TEXT,
          tanggal_kembali TEXT,
          status TEXT
        )
      ''');

        // BUKU 1
        await db.insert('books', {
          'title': 'Pemrograman Android',
          'author': 'Nazruddin Safaat',
          'category': 'Teknologi',
          'stock': 3,
          'year': '2015',
          'publisher': 'Informatika',
          'description': 'Belajar Android',
          'language': 'Indonesia',
          'pages': '512',
          'isbn': '123456',
          'image': 'assets/images/Android.png',
        });

        // BUKU 2
        await db.insert('books', {
          'title': 'Basis Data',
          'author': 'Rosa A.S',
          'category': 'Teknologi',
          'stock': 2,
          'year': '2018',
          'publisher': 'Andi Publisher',
          'description':
              'Mempelajari konsep basis data dan SQL secara lengkap.',
          'language': 'Indonesia',
          'pages': '420',
          'isbn': '978-979-29-7123-1',
          'image': 'assets/images/Basis data.png',
        });

        // BUKU 3
        await db.insert('books', {
          'title': 'Dasar-Dasar Teknik Informatika',
          'author': 'Novega Pratama Adiputra',
          'category': 'Teknologi',
          'stock': 3,
          'year': '2020',
          'publisher': 'Deepublish',
          'description': 'Pengantar dunia teknik informatika dan komputer.',
          'language': 'Indonesia',
          'pages': '117',
          'isbn': '978-623-02-0819-5',
          'image': 'assets/images/Dasar-dasar.png',
        });

        // BUKU 4
        await db.insert('books', {
          'title': 'Pengantar Teknologi Informatika dan Komunikasi Data',
          'author': 'Bagaskoro,S.Kom.,M.M.',
          'category': 'Teknologi',
          'stock': 4,
          'year': '2019',
          'publisher': 'Graha Ilmu',
          'description':
              'Membahas teknologi informasi dan komunikasi data modern.',
          'language': 'Indonesia',
          'pages': '121',
          'isbn': '978-623-209-852-7',
          'image': 'assets/images/Pengantar.png',
        });

        // BUKU 5
        await db.insert('books', {
          'title': 'Dasar-Dasar Network Planning',
          'author': 'Drs. Sofwan Badri',
          'category': 'Teknologi',
          'stock': 2,
          'year': '2005',
          'publisher': 'Rineka Cipta',
          'description':
              'Buku "Dasar-Dasar Network Planning" merupakan buku panduan teoretis dan praktis yang membahas mengenai teknik perencanaan, penjadwalan, serta pengendalian suatu proyek atau kegiatan melalui metode Jaringan Kerja (Network Planning)',
          'language': 'Indonesia',
          'pages': '136',
          'isbn': '979-518-08-0',
          'image': 'assets/images/Dasar-dasar Network Planning.png',
        });

        // BUKU 6
        await db.insert('books', {
          'title': 'Metode Penelitian Bisnis',
          'author': 'Prof. Dr. Sugiyono',
          'category': 'Bisnis',
          'stock': 5,
          'year': '2015',
          'publisher': 'Alfabeta(Bandung)',
          'description':
              'Buku "Metode Penelitian Bisnis" karya Prof. Dr. Sugiyono merupakan salah satu buku referensi ("buku sakti") paling populer dan paling banyak digunakan oleh mahasiswa tingkat akhir, khususnya di program studi Manajemen, Akuntansi, Bisnis, dan rumpun ilmu sosial lainnya untuk menyusun skripsi, tesis, atau disertasi',
          'language': 'Indonesia',
          'pages': '300',
          'isbn': '979-8433-36-9',
          'image': 'assets/images/Metode penelitian bisnis.png',
        });

        // BUKU 7
        await db.insert('books', {
          'title': 'Harus Bisa! Seni Memimpin ala SBY',
          'author': 'Dr. Dino Patti Djalal',
          'category': 'Kepemimpinan',
          'stock': 6,
          'year': '2009',
          'publisher': 'Red & White Publishing (R&W)',
          'description':
              'Buku "Harus Bisa!" merupakan catatan harian dan refleksi mendalam yang ditulis oleh Dr. Dino Patti Djalal, yang kala itu menjabat sebagai Juru Bicara Presiden Bidang Luar Negeri. Buku ini memberikan pandangan dari "orang dalam" mengenai gaya kepemimpinan, cara kerja, serta metodologi pengambilan keputusan Presiden ke-6 Republik Indonesia, Susilo Bambang Yudhoyono (SBY).',
          'language': 'Indonesia',
          'pages': '430',
          'isbn': '978-979-1008-10-5',
          'image': 'assets/images/harus bisa.png',
        });

        // BUKU 8
        await db.insert('books', {
          'title': 'Manajemen & Analisa Data Kesehatan',
          'author': 'Najmah, SKM., MPH',
          'category': 'Kesehatan',
          'stock': 10,
          'year': '2013',
          'publisher': 'Nuha Medika(Yogyakarta)',
          'description':
              'Buku "Manajemen & Analisa Data Kesehatan" karya Najmah, SKM, MPH ini merupakan buku panduan praktis yang dirancang khusus untuk membantu mahasiswa, dosen, maupun praktisi di bidang kesehatan (seperti Kesehatan Masyarakat, Keperawatan, Kebidanan, dan Kedokteran) dalam mengolah data hasil penelitian.',
          'language': 'Indonesia',
          'pages': '200',
          'isbn': '978-602-9129-00-7',
          'image': 'assets/images/managemen & analisis.png',
        });

        // BUKU 9
        await db.insert('books', {
          'title': 'Strategi: Bagaimana Meraih Keunggulan Kompetitif?',
          'author': 'Prof. Mudrajad Kuncoro, Ph.D',
          'category': 'Manajemen Strategi',
          'stock': 3,
          'year': '2005',
          'publisher': 'Erlangga',
          'description':
              'Buku "Strategi: Bagaimana Meraih Keunggulan Kompetitif?" karya ekonom dan pakar manajemen terkemuka Prof. Mudrajad Kuncoro, Ph.D., merupakan buku teks yang membahas bagaimana sebuah organisasi atau perusahaan merancang strategi terbaik agar mampu bertahan dan memenangkan persaingan di dunia bisnis yang dinamis.',
          'language': 'Indonesia',
          'pages': '260',
          'isbn': '979-781-241-3',
          'image': 'assets/images/Strategi.png',
        });

        // BUKU 10
        await db.insert('books', {
          'title': 'Anatomi dan Fisiologi untuk Paramedis',
          'author': 'Evelyn C. Pearce',
          'category': 'Kesehatan',
          'stock': 20,
          'year': '1979',
          'publisher': 'PT Gramedia Pustaka Utama(Jakarta)',
          'description':
              'Buku "Anatomi dan Fisiologi untuk Paramedis" karya Evelyn C. Pearce merupakan salah satu buku teks paling legendaris, monumental, dan menjadi "buku wajib" lintas generasi bagi mahasiswa di bidang kesehatan. Buku ini dirancang khusus untuk memenuhi kebutuhan para tenaga paramedis (seperti perawat, bidan, dan asisten medis) dalam memahami struktur fisik tubuh manusia beserta fungsinya.',
          'language': 'Indonesia',
          'pages': '400',
          'isbn': '979-403-014-3',
          'image': 'assets/images/Anatomi dan fisiologi.png',
        });

        // BUKU 11
        await db.insert('books', {
          'title':
              'Seri Kesehatan Lingkungan: Kesehatan Lingkungan Permukiman Perkotaan',
          'author': 'Imam Santoso',
          'category': 'Kesehatan',
          'stock': 10,
          'year': '2014',
          'publisher': 'Gosyen Publishing(Yogyakarta)',
          'description':
              'Buku "Kesehatan Lingkungan Permukiman Perkotaan" karya Imam Santoso merupakan buku teks akademis yang membahas titik temu antara pertumbuhan wilayah urban (perkotaan) dengan dampaknya terhadap derajat kesehatan masyarakat dan kualitas lingkungan hidup.',
          'language': 'Indonesia',
          'pages': '180',
          'isbn': '978-602-9413-88-5',
          'image': 'assets/images/Kesehatan Lingkungan.png',
        });

        // BUKU 12
        await db.insert('books', {
          'title': 'Keperawatan Jiwa: Terapi Aktivitas Kelompok',
          'author': 'Dr. Budi Anna Keliat,SKp,M.App.Sc. dan Akemat,S.Kp,M.Kep',
          'category': 'Keperawatan',
          'stock': 6,
          'year': '2004',
          'publisher': 'Penerbit Buku Kedokteran EGC(Jakarta)',
          'description':
              'Buku "Keperawatan Jiwa: Terapi Aktivitas Kelompok" karya pakar keperawatan jiwa terkemuka Indonesia, Dr. Budi Anna Keliat, merupakan buku panduan klinis dan akademis yang sangat spesifik. Buku ini disusun sebagai acuan kerja bagi perawat atau mahasiswa keperawatan dalam merencanakan dan menjalankan modalitas terapi khusus pada pasien yang mengalami gangguan jiwa.',
          'language': 'Indonesia',
          'pages': '140',
          'isbn': '979-448-715-5',
          'image': 'assets/images/keperawatan jiwa.png',
        });

        await db.insert('peminjaman', {
          'nama': 'Puspita',
          'judul_buku': 'Pemrograman Android',
          'penulis': 'Nazruddin Safaat',
          'gambar': 'assets/images/Android.png',
          'tanggal_pinjam': '16-06-2026',
          'tanggal_kembali': '23-06-2026',
          'status': 'Dipinjam',
        });
      },
    );
  }

  static Future<List<Map<String, dynamic>>> getAllUsers() async {
    final db = await database();

    return await db.query('users', orderBy: 'id DESC');
  }

  // REGISTER USER

  static Future<int> registerUser(
    String username,
    String email,
    String password,
  ) async {
    final db = await database();

    final result = await db.insert('users', {
      'username': username,
      'email': email,
      'password': password,
      'role': 'user',
    });

    print(await db.query('users'));

    return result;
  }
  // LOGIN

  static Future<Map<String, dynamic>?> login(
    String username,
    String password,
  ) async {
    final db = await database();

    final result = await db.query(
      'users',
      where: 'username=? AND password=?',
      whereArgs: [username, password],
    );

    if (result.isNotEmpty) {
      return result.first;
    }

    return null;
  }

  static Future<int> insertBook({
    required String title,
    required String author,
    required String category,
    required String publisher,
    required String year,
    required int stock,
    required String description,
    required String language,
    required String pages,
    required String isbn,
    required String image,
  }) async {
    final db = await database();

    return await db.insert('books', {
      'title': title,
      'author': author,
      'category': category,
      'publisher': publisher,
      'year': year,
      'stock': stock,
      'description': description,
      'language': language,
      'pages': pages,
      'isbn': isbn,
      'image': image,
    });
  }

  static Future<int> updateBook({
    required int id,
    required String title,
    required String author,
    required String category,
    required String publisher,
    required int year,
    required int stock,
    required String description,
    required String image,
  }) async {
    final db = await database();

    return await db.update(
      'books',
      {
        'title': title,
        'author': author,
        'category': category,
        'publisher': publisher,
        'year': year.toString(),
        'stock': stock,
        'description': description,
        'image': image,
      },
      where: 'id=?',
      whereArgs: [id],
    );
  }
}
