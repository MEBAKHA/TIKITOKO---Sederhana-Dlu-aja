// ============================================================
// IMPORT / MENGAMBIL KODE DARI FILE LAIN
// ============================================================

// Flutter menyediakan berbagai komponen untuk membuat tampilan aplikasi.
// Contohnya: Text, Button, TextField, Scaffold, Icon, dan lain-lain.
import 'package:flutter/material.dart';

// Mengambil HomeScreen dari file home_screen.dart.
// File ini kemungkinan berisi halaman utama aplikasi setelah login.
import 'home_screen.dart';


// ============================================================
// LOGIN SCREEN
// ============================================================

// "StatefulWidget" digunakan ketika tampilan atau datanya
// bisa berubah selama aplikasi sedang berjalan.
//
// Contohnya di halaman login ini:
// - Password bisa disembunyikan / ditampilkan
// - Pesan error bisa muncul / hilang
// - Bahasa bisa berubah
//
// Karena ada data yang berubah, kita menggunakan StatefulWidget.
class LoginScreen extends StatefulWidget {

  // ----------------------------------------------------------
  // DATA YANG DIKIRIM DARI HALAMAN SEBELUMNYA
  // ----------------------------------------------------------

  // Menyimpan apakah aplikasi sedang menggunakan Dark Mode.
  final bool isDarkMode;

  // Fungsi yang akan dijalankan ketika tombol ganti tema ditekan.
  //
  // VoidCallback artinya:
  // "sebuah fungsi yang tidak menerima parameter
  // dan tidak mengembalikan nilai".
  final VoidCallback onToggleTheme;

  // Menyimpan bahasa yang sedang digunakan.
  //
  // Contoh:
  // 'id' = Bahasa Indonesia
  // 'en' = Bahasa Inggris
  final String currentLanguage;

  // Fungsi untuk mengganti bahasa.
  final VoidCallback onToggleLanguage;


  // ----------------------------------------------------------
  // CONSTRUCTOR
  // ----------------------------------------------------------

  // Constructor digunakan ketika kita membuat LoginScreen.
  //
  // "required" berarti data tersebut WAJIB diberikan
  // ketika LoginScreen dibuat.
  const LoginScreen({
    super.key,

    required this.isDarkMode,
    required this.onToggleTheme,
    required this.currentLanguage,
    required this.onToggleLanguage,
  });


  // ----------------------------------------------------------
  // MEMBUAT STATE DARI LOGIN SCREEN
  // ----------------------------------------------------------

  // Karena LoginScreen adalah StatefulWidget,
  // kita membutuhkan sebuah State untuk menyimpan data
  // yang dapat berubah.
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}


// ============================================================
// STATE LOGIN SCREEN
// ============================================================

// Di sinilah data yang bisa berubah selama halaman login
// digunakan akan disimpan.
//
// Tanda "_" di awal nama biasanya berarti:
// variabel/fungsi ini hanya digunakan di dalam class ini.
class _LoginScreenState extends State<LoginScreen> {


  // ==========================================================
  // TEXT CONTROLLER
  // ==========================================================

  // TextEditingController digunakan untuk mengambil
  // tulisan yang diketik user ke dalam TextField.

  // Controller untuk Username.
  final TextEditingController _usernameController =
      TextEditingController();

  // Controller untuk Password.
  final TextEditingController _passwordController =
      TextEditingController();


  // ==========================================================
  // STATE PASSWORD
  // ==========================================================

  // true  = password disembunyikan
  // false = password ditampilkan
  //
  // Karena nilainya bisa berubah ketika tombol mata ditekan,
  // variabel ini termasuk "state".
  bool _obscurePassword = true;


  // ==========================================================
  // STATE PESAN ERROR
  // ==========================================================

  // String? berarti variabel ini bisa berisi String
  // ATAU null.
  //
  // null berarti belum ada pesan error.
  //
  // Contoh:
  // _errorMessage = "Password salah";
  //
  // Artinya pesan error akan ditampilkan.
  String? _errorMessage;


  // ==========================================================
  // FUNGSI LOGIN
  // ==========================================================

  // Fungsi ini dijalankan ketika user menekan
  // tombol "MASUK SEKARANG".
  void _handleLogin() {

    // Menutup keyboard setelah tombol login ditekan.
    //
    // FocusScope.of(context) mencari bagian aplikasi
    // yang sedang mendapatkan fokus.
    //
    // unfocus() menghilangkan fokus tersebut.
    //
    // Hasilnya: keyboard di HP akan disembunyikan.
    FocusScope.of(context).unfocus();


    // --------------------------------------------------------
    // MENGAMBIL INPUT USER
    // --------------------------------------------------------

    // .text mengambil tulisan yang ada di TextField username.
    //
    // .trim() menghapus spasi kosong di awal dan akhir tulisan.
    //
    // Contoh:
    // "  admin  "
    //
    // menjadi:
    // "admin"
    final username = _usernameController.text.trim();

    // Mengambil password yang diketik user.
    final password = _passwordController.text.trim();


    // ========================================================
    // PEMERIKSAAN LOGIN
    // ========================================================

    // Ini adalah login DUMMY.
    //
    // Artinya belum menggunakan database atau server.
    //
    // Username yang benar:
    // admin
    //
    // Password yang benar:
    // 12345
    //
    // Operator "&&" berarti "DAN".
    //
    // Jadi:
    //
    // username harus admin
    // DAN
    // password harus 12345
    //
    // Kalau salah satu saja tidak cocok,
    // login dianggap gagal.
    if (username == 'admin' && password == '12345') {


      // ------------------------------------------------------
      // LOGIN BERHASIL
      // ------------------------------------------------------

      // setState() memberi tahu Flutter:
      //
      // "Ada data yang berubah, tolong gambar ulang
      // bagian tampilan yang diperlukan."
      //
      // Di sini kita menghapus pesan error.
      setState(() {
        _errorMessage = null;
      });


      // ------------------------------------------------------
      // PINDAH KE HOMESCREEN
      // ------------------------------------------------------

      // Navigator digunakan untuk berpindah halaman.
      //
      // pushReplacement berarti:
      // halaman Login diganti dengan HomeScreen.
      //
      // Bedanya dengan Navigator.push:
      //
      // push:
      // Login -> Home
      //
      // User masih bisa menekan tombol Back
      // dan kembali ke Login.
      //
      // pushReplacement:
      // Login -> Home
      //
      // Halaman Login diganti sehingga tidak berada
      // di posisi sebelumnya dalam stack navigasi.
      Navigator.pushReplacement(
        context,

        // Membuat halaman HomeScreen baru.
        MaterialPageRoute(
          builder: (context) => HomeScreen(

            // Mengirim status Dark Mode ke HomeScreen.
            isDarkMode: widget.isDarkMode,

            // Mengirim fungsi untuk mengganti tema.
            onToggleTheme: widget.onToggleTheme,

            // Mengirim bahasa yang sedang digunakan.
            currentLanguage: widget.currentLanguage,

            // Mengirim fungsi untuk mengganti bahasa.
            onToggleLanguage: widget.onToggleLanguage,

            // Mengirim username yang berhasil login.
            username: username,
          ),
        ),
      );

    } else {

      // ------------------------------------------------------
      // LOGIN GAGAL
      // ------------------------------------------------------

      // Jika username atau password salah,
      // kita membuat pesan error.
      setState(() {

        // Jika bahasa aplikasi Indonesia...
        _errorMessage = widget.currentLanguage == 'id'

            // Maka tampilkan pesan Bahasa Indonesia.
            ? 'Username atau Password salah!\n(Coba: admin / 12345)'

            // Jika bukan Indonesia,
            // tampilkan Bahasa Inggris.
            : 'Incorrect Username or Password!\n(Try: admin / 12345)';
      });
    }
  }


  // ==========================================================
  // BUILD
  // ==========================================================

  // build() adalah bagian yang bertugas membuat
  // tampilan UI aplikasi.
  //
  // Setiap kali state tertentu berubah,
  // Flutter dapat menjalankan build() lagi
  // untuk memperbarui tampilan.
  @override
  Widget build(BuildContext context) {

    // Mengecek apakah bahasa yang sedang digunakan
    // adalah Bahasa Indonesia.
    //
    // true  -> Bahasa Indonesia
    // false -> Bahasa Inggris
    final isIndo = widget.currentLanguage == 'id';


    // Mengambil Theme yang sedang digunakan aplikasi.
    //
    // Dengan Theme.of(context), kita bisa mengambil
    // warna, font, dan pengaturan tema dari Flutter.
    final theme = Theme.of(context);


    // ========================================================
    // SCAFFOLD
    // ========================================================

    // Scaffold adalah struktur dasar sebuah halaman Flutter.
    //
    // Scaffold biasanya memiliki:
    // - AppBar
    // - Body
    // - FloatingActionButton
    // - Drawer
    // dan lain-lain.
    return Scaffold(


      // ======================================================
      // APP BAR
      // ======================================================

      appBar: AppBar(

        // Membuat background AppBar transparan.
        backgroundColor: Colors.transparent,

        // Menghilangkan bayangan AppBar.
        elevation: 0,

        // actions adalah kumpulan tombol
        // yang berada di sisi kanan AppBar.
        actions: [


          // --------------------------------------------------
          // TOMBOL BAHASA
          // --------------------------------------------------

          TextButton.icon(

            // Ketika tombol ditekan,
            // jalankan fungsi untuk mengganti bahasa.
            onPressed: widget.onToggleLanguage,

            // Icon globe/bahasa.
            icon: const Icon(
              Icons.language,
              size: 24,
            ),

            // Tulisan tombol.
            label: Text(

              // Kalau Indonesia:
              // ID 🇮🇩
              //
              // Kalau Inggris:
              // EN 🇺🇸
              isIndo ? 'ID 🇮🇩' : 'EN 🇺🇸',

              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ),


          // --------------------------------------------------
          // TOMBOL DARK MODE / LIGHT MODE
          // --------------------------------------------------

          IconButton(

            // Ketika ditekan, jalankan fungsi
            // untuk mengganti tema.
            onPressed: widget.onToggleTheme,

            // Menentukan icon berdasarkan kondisi Dark Mode.
            //
            // Kalau Dark Mode sedang aktif:
            // tampilkan icon matahari.
            //
            // Kalau Light Mode:
            // tampilkan icon bulan.
            icon: Icon(
              widget.isDarkMode
                  ? Icons.wb_sunny
                  : Icons.nightlight_round,
              size: 26,
            ),

            // Tooltip adalah teks kecil
            // yang muncul ketika tombol disentuh/di-hover.
            tooltip: isIndo
                ? 'Ganti Tampilan'
                : 'Toggle Theme',
          ),


          // Memberikan jarak 8 pixel di sebelah kanan.
          const SizedBox(width: 8),
        ],
      ),


      // ======================================================
      // BODY
      // ======================================================

      // Body adalah bagian utama halaman.
      body: SafeArea(

        // SafeArea membantu memastikan UI tidak tertutup
        // oleh notch, status bar, atau bagian layar tertentu.
        child: Center(

          // Membuat seluruh konten berada di tengah.
          child: SingleChildScrollView(

            // Memberikan jarak dari sisi layar.
            //
            // horizontal = kiri dan kanan
            // vertical   = atas dan bawah
            padding: const EdgeInsets.symmetric(
              horizontal: 24,
              vertical: 16,
            ),

            // Membatasi lebar konten.
            //
            // Berguna ketika aplikasi dibuka di tablet
            // atau browser yang layarnya sangat lebar.
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: 450,
              ),


              // ==================================================
              // CARD LOGIN
              // ==================================================

              // Card membuat kotak dengan tampilan
              // seperti kartu.
              child: Card(

                // Memberikan efek bayangan.
                elevation: 8,

                // Warna bayangan mengikuti warna utama tema.
                shadowColor:
                    theme.colorScheme.primary.withOpacity(0.2),

                // Membuat sudut Card menjadi bulat.
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(28),
                ),


                // ==================================================
                // ISI CARD
                // ==================================================

                child: Padding(

                  // Memberikan jarak 28 pixel
                  // antara isi dan tepi Card.
                  padding: const EdgeInsets.all(28.0),

                  child: Column(

                    // Column digunakan untuk menyusun widget
                    // dari ATAS ke BAWAH.
                    mainAxisSize: MainAxisSize.min,

                    // Anak-anak Column memenuhi lebar yang tersedia.
                    crossAxisAlignment:
                        CrossAxisAlignment.stretch,

                    children: [


                      // =================================================
                      // LOGO
                      // =================================================

                      Container(

                        // Memberikan ruang di sekitar icon.
                        padding: const EdgeInsets.all(16),

                        decoration: BoxDecoration(

                          // Background icon menggunakan
                          // warna utama aplikasi dengan transparansi.
                          color: theme.colorScheme.primary
                              .withOpacity(0.1),

                          // Membuat bentuk Container menjadi lingkaran.
                          shape: BoxShape.circle,
                        ),

                        // Icon tas belanja.
                        child: Icon(
                          Icons.shopping_bag_rounded,

                          // Ukuran icon.
                          size: 60,

                          // Warna icon mengikuti warna utama aplikasi.
                          color: theme.colorScheme.primary,
                        ),
                      ),


                      // Memberikan jarak vertikal 16 pixel.
                      const SizedBox(height: 16),


                      // =================================================
                      // NAMA APLIKASI
                      // =================================================

                      Text(
                        'TIKITOKO',

                        // Membuat tulisan berada di tengah.
                        textAlign: TextAlign.center,

                        // Mengatur style tulisan.
                        style: theme.textTheme.headlineMedium?.copyWith(

                          // Membuat tulisan tebal.
                          fontWeight: FontWeight.bold,

                          // Memberikan sedikit jarak antar huruf.
                          letterSpacing: 1.2,

                          // Menggunakan warna utama aplikasi.
                          color: theme.colorScheme.primary,
                        ),
                      ),


                      const SizedBox(height: 8),


                      // =================================================
                      // SUBJUDUL
                      // =================================================

                      Text(

                        // Jika Indonesia:
                        // Selamat Datang! Silakan Masuk
                        //
                        // Jika Inggris:
                        // Welcome! Please Sign In
                        isIndo
                            ? 'Selamat Datang! Silakan Masuk'
                            : 'Welcome! Please Sign In',

                        textAlign: TextAlign.center,

                        style: theme.textTheme.bodyMedium,
                      ),


                      const SizedBox(height: 32),


                      // =================================================
                      // LABEL USERNAME
                      // =================================================

                      Text(
                        isIndo
                            ? 'Nama Pengguna / Username'
                            : 'Username',

                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),


                      const SizedBox(height: 8),


                      // =================================================
                      // INPUT USERNAME
                      // =================================================

                      // TextField adalah kotak tempat user
                      // mengetik sesuatu.
                      TextField(

                        // Menghubungkan TextField dengan
                        // username controller.
                        //
                        // Dengan controller ini kita bisa mengambil
                        // tulisan yang diketik user.
                        controller: _usernameController,

                        // Ukuran tulisan yang diketik user.
                        style: const TextStyle(
                          fontSize: 18,
                        ),

                        // Mengatur tampilan TextField.
                        decoration: InputDecoration(

                          // Tulisan petunjuk sebelum user mengetik.
                          hintText: isIndo
                              ? 'Ketik admin'
                              : 'Type admin',

                          // Icon orang di sebelah kiri.
                          prefixIcon: const Icon(
                            Icons.person,
                            size: 28,
                          ),

                          // Membuat garis TextField berbentuk bulat.
                          border: OutlineInputBorder(
                            borderRadius:
                                BorderRadius.circular(16),
                          ),

                          // Mengatur jarak di dalam TextField.
                          contentPadding:
                              const EdgeInsets.symmetric(
                            vertical: 18,
                            horizontal: 16,
                          ),
                        ),
                      ),


                      const SizedBox(height: 20),


                      // =================================================
                      // LABEL PASSWORD
                      // =================================================

                      Text(
                        isIndo
                            ? 'Kata Sandi / Password'
                            : 'Password',

                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),


                      const SizedBox(height: 8),


                      // =================================================
                      // INPUT PASSWORD
                      // =================================================

                      TextField(

                        // Menghubungkan TextField dengan
                        // password controller.
                        controller: _passwordController,

                        // Kalau true:
                        // password menjadi titik-titik.
                        //
                        // Kalau false:
                        // password terlihat.
                        obscureText: _obscurePassword,

                        style: const TextStyle(
                          fontSize: 18,
                        ),

                        decoration: InputDecoration(

                          // Petunjuk input.
                          hintText: isIndo
                              ? 'Ketik 12345'
                              : 'Type 12345',

                          // Icon kunci di sebelah kiri.
                          prefixIcon: const Icon(
                            Icons.lock,
                            size: 28,
                          ),


                          // ------------------------------------------------
                          // TOMBOL MATA
                          // ------------------------------------------------

                          // suffixIcon berarti icon di sebelah kanan
                          // TextField.
                          suffixIcon: IconButton(

                            // Menentukan icon berdasarkan kondisi password.
                            //
                            // Kalau password disembunyikan:
                            // visibility_off
                            //
                            // Kalau password terlihat:
                            // visibility
                            icon: Icon(
                              _obscurePassword
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                              size: 28,
                            ),

                            // Ketika icon mata ditekan...
                            onPressed: () {

                              // Kita mengubah nilai
                              // _obscurePassword.
                              setState(() {

                                // true menjadi false
                                // false menjadi true
                                _obscurePassword =
                                    !_obscurePassword;
                              });
                            },
                          ),


                          border: OutlineInputBorder(
                            borderRadius:
                                BorderRadius.circular(16),
                          ),

                          contentPadding:
                              const EdgeInsets.symmetric(
                            vertical: 18,
                            horizontal: 16,
                          ),
                        ),
                      ),


                      const SizedBox(height: 16),


                      // =================================================
                      // PESAN ERROR
                      // =================================================

                      // "if" di dalam children memungkinkan kita
                      // menampilkan widget hanya ketika kondisi tertentu
                      // terpenuhi.
                      //
                      // Kalau _errorMessage TIDAK null,
                      // berarti ada error dan kita tampilkan Container.
                      if (_errorMessage != null) ...[

                        Container(

                          padding: const EdgeInsets.all(12),

                          decoration: BoxDecoration(

                            // Background merah muda.
                            color: Colors.red.shade100,

                            // Sudut kotak dibuat bulat.
                            borderRadius:
                                BorderRadius.circular(12),
                          ),

                          child: Text(

                            // Tampilkan isi pesan error.
                            _errorMessage!,

                            textAlign: TextAlign.center,

                            style: const TextStyle(
                              color: Colors.red,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),


                        const SizedBox(height: 16),
                      ],


                      // =================================================
                      // TOMBOL LOGIN
                      // =================================================

                      // SizedBox digunakan untuk menentukan ukuran
                      // tombol secara lebih spesifik.
                      SizedBox(

                        // Tinggi tombol adalah 56 pixel.
                        height: 56,

                        child: ElevatedButton(

                          // Ketika tombol ditekan,
                          // jalankan fungsi _handleLogin().
                          onPressed: _handleLogin,


                          // Mengatur tampilan tombol.
                          style: ElevatedButton.styleFrom(

                            // Background tombol menggunakan
                            // warna utama aplikasi.
                            backgroundColor:
                                theme.colorScheme.primary,

                            // Warna tulisan dan icon tombol.
                            foregroundColor: Colors.white,

                            // Membuat sudut tombol bulat.
                            shape: RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius.circular(16),
                            ),

                            // Memberikan sedikit bayangan.
                            elevation: 4,
                          ),


                          // Isi tombol.
                          child: Row(

                            // Semua isi tombol berada di tengah.
                            mainAxisAlignment:
                                MainAxisAlignment.center,

                            children: [


                              // Tulisan tombol.
                              Text(
                                isIndo
                                    ? 'MASUK SEKARANG'
                                    : 'LOG IN NOW',

                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),


                              // Jarak antara tulisan dan icon.
                              const SizedBox(width: 8),


                              // Icon panah.
                              const Icon(
                                Icons.arrow_forward_rounded,
                                size: 26,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}