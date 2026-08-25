// ============================================================
// IMPORT
// ============================================================

// Mengambil library Material dari Flutter.
//
// Library ini menyediakan berbagai komponen UI Flutter,
// seperti Text, Scaffold, AppBar, Card, Button,
// CircleAvatar, Icon, dan lain-lain.
import 'package:flutter/material.dart';

// Mengambil LoginScreen dari file login_screen.dart.
//
// File ini diperlukan karena ketika user Logout,
// aplikasi akan kembali ke halaman LoginScreen.
import 'login_screen.dart';


// ============================================================
// PROFILE SCREEN
// ============================================================

// ProfileScreen adalah halaman untuk menampilkan
// informasi pengguna.
//
// Kita menggunakan StatelessWidget karena halaman ini
// tidak memiliki data internal yang perlu berubah.
//
// Data seperti username dan bahasa diberikan dari
// HomeScreen ketika ProfileScreen dibuat.
class ProfileScreen extends StatelessWidget {


  // ==========================================================
  // DATA PENGGUNA
  // ==========================================================

  // Username pengguna yang sedang login.
  //
  // Contoh:
  // username = "admin"
  final String username;


  // Bahasa yang sedang digunakan aplikasi.
  //
  // 'id' = Bahasa Indonesia
  // 'en' = Bahasa Inggris
  final String currentLanguage;


  // Menyimpan apakah aplikasi sedang menggunakan Dark Mode.
  final bool isDarkMode;


  // Fungsi untuk mengganti Dark Mode / Light Mode.
  final VoidCallback onToggleTheme;


  // ==========================================================
  // CONSTRUCTOR
  // ==========================================================

  // Constructor digunakan ketika ProfileScreen dibuat.
  //
  // Semua data di bawah ini wajib diberikan
  // karena menggunakan "required".
  const ProfileScreen({
    super.key,

    required this.username,
    required this.currentLanguage,
    required this.isDarkMode,
    required this.onToggleTheme,
  });


  // ==========================================================
  // BUILD
  // ==========================================================

  // build() bertugas membuat tampilan ProfileScreen.
  @override
  Widget build(BuildContext context) {


    // Mengecek apakah bahasa yang sedang digunakan
    // adalah Bahasa Indonesia.
    //
    // Kalau:
    // currentLanguage == 'id'
    //
    // maka:
    // isIndo = true
    //
    // Kalau bahasa Inggris:
    // isIndo = false
    final isIndo = currentLanguage == 'id';


    // Mengambil Theme aplikasi.
    //
    // Dengan Theme.of(context), kita bisa mendapatkan
    // warna dan style yang sedang digunakan aplikasi.
    final theme = Theme.of(context);


    // ========================================================
    // SCAFFOLD
    // ========================================================

    // Scaffold adalah struktur dasar sebuah halaman Flutter.
    return Scaffold(


      // ======================================================
      // APP BAR
      // ======================================================

      appBar: AppBar(

        // Judul AppBar berubah berdasarkan bahasa.
        //
        // Indonesia:
        // "Profil Saya"
        //
        // Inggris:
        // "My Profile"
        title: Text(
          isIndo ? 'Profil Saya' : 'My Profile',
        ),

        // Flutter secara otomatis dapat menampilkan
        // tombol Back pada AppBar ketika halaman ini
        // dibuka menggunakan Navigator.push().
        //
        // Jadi kita tidak perlu membuat tombol Back sendiri.
      ),


      // ======================================================
      // BODY
      // ======================================================

      body: SafeArea(

        // SafeArea menjaga agar konten tidak tertutup
        // oleh status bar, notch, atau bagian layar tertentu.
        child: Center(

          // Membuat konten berada di tengah.
          child: SingleChildScrollView(

            // Memberikan jarak 24 pixel dari semua sisi.
            //
            // Ini juga membuat halaman dapat di-scroll
            // jika layar terlalu kecil.
            padding: const EdgeInsets.all(24.0),

            child: ConstrainedBox(

              // Membatasi lebar maksimum konten menjadi 500 pixel.
              //
              // Ini berguna ketika aplikasi dibuka di tablet
              // atau desktop supaya kontennya tidak terlalu lebar.
              constraints: const BoxConstraints(
                maxWidth: 500,
              ),

              // ==================================================
              // ISI HALAMAN
              // ==================================================

              child: Column(

                // Column menyusun semua widget
                // dari atas ke bawah.
                children: [


                  // =================================================
                  // AVATAR / FOTO PROFIL
                  // =================================================

                  CircleAvatar(

                    // Radius menentukan ukuran lingkaran.
                    radius: 50,

                    // Background avatar menggunakan
                    // warna utama aplikasi.
                    backgroundColor:
                        theme.colorScheme.primary,

                    // Icon orang berwarna putih.
                    child: const Icon(
                      Icons.person,
                      size: 60,
                      color: Colors.white,
                    ),
                  ),


                  // Memberikan jarak antara avatar
                  // dan username.
                  const SizedBox(height: 16),


                  // =================================================
                  // USERNAME
                  // =================================================

                  Text(

                    // .toUpperCase() mengubah username
                    // menjadi huruf besar.
                    //
                    // Contoh:
                    //
                    // "admin"
                    //
                    // menjadi:
                    //
                    // "ADMIN"
                    username.toUpperCase(),

                    // Menggunakan style headline dari Theme.
                    style: theme.textTheme.headlineMedium,
                  ),


                  // =================================================
                  // STATUS USER
                  // =================================================

                  Text(

                    // Teks berubah sesuai bahasa.
                    //
                    // Indonesia:
                    // "Pengguna Terverifikasi"
                    //
                    // Inggris:
                    // "Verified User"
                    isIndo
                        ? 'Pengguna Terverifikasi'
                        : 'Verified User',

                    style: const TextStyle(
                      color: Colors.grey,
                      fontSize: 16,
                    ),
                  ),


                  const SizedBox(height: 32),


                  // =================================================
                  // DETAIL INFORMASI USER
                  // =================================================

                  // Card digunakan untuk mengelompokkan
                  // informasi pengguna dalam sebuah kotak.
                  Card(

                    // Memberikan sedikit efek bayangan.
                    elevation: 2,

                    // Membuat sudut Card menjadi bulat.
                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(16),
                    ),

                    // Isi Card.
                    child: Column(
                      children: [


                        // =============================================
                        // INFORMASI EMAIL
                        // =============================================

                        // ListTile adalah widget yang sangat berguna
                        // untuk membuat baris informasi.
                        //
                        // Biasanya memiliki:
                        // leading  = icon sebelah kiri
                        // title    = judul
                        // subtitle = informasi tambahan
                        ListTile(

                          // Icon email di sebelah kiri.
                          leading: const Icon(
                            Icons.email,
                            size: 28,
                          ),

                          // Judul informasi.
                          title: Text(
                            isIndo
                                ? 'Email'
                                : 'Email Address',
                          ),

                          // Isi email.
                          subtitle: const Text(
                            'admin@tikitoko.com',
                            style: TextStyle(
                              fontSize: 16,
                            ),
                          ),
                        ),


                        // =============================================
                        // PEMISAH
                        // =============================================

                        // Divider membuat garis horizontal
                        // untuk memisahkan informasi.
                        const Divider(
                          height: 1,
                        ),


                        // =============================================
                        // INFORMASI NOMOR TELEPON
                        // =============================================

                        ListTile(

                          // Icon telepon.
                          leading: const Icon(
                            Icons.phone,
                            size: 28,
                          ),

                          // Judul.
                          title: Text(
                            isIndo
                                ? 'Nomor Telepon'
                                : 'Phone Number',
                          ),

                          // Nomor telepon.
                          subtitle: const Text(
                            '+62 812-3456-7890',
                            style: TextStyle(
                              fontSize: 16,
                            ),
                          ),
                        ),


                        // Garis pemisah.
                        const Divider(
                          height: 1,
                        ),


                        // =============================================
                        // STATUS AKUN
                        // =============================================

                        ListTile(

                          // Icon tanda akun terverifikasi.
                          leading: const Icon(
                            Icons.verified_user,
                            size: 28,
                          ),

                          // Judul.
                          title: Text(
                            isIndo
                                ? 'Status Akun'
                                : 'Account Status',
                          ),

                          // Status akun.
                          subtitle: Text(
                            isIndo
                                ? 'Aktif (Admin)'
                                : 'Active (Admin)',

                            style: const TextStyle(
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),


                  const SizedBox(height: 32),


                  // =================================================
                  // TOMBOL LOGOUT
                  // =================================================

                  // SizedBox digunakan supaya kita bisa
                  // menentukan ukuran tombol.
                  SizedBox(

                    // double.infinity berarti:
                    //
                    // "gunakan seluruh lebar yang tersedia".
                    //
                    // Jadi tombol akan memenuhi lebar Card/konten.
                    width: double.infinity,

                    // Tinggi tombol 56 pixel.
                    height: 56,


                    // ElevatedButton.icon adalah tombol
                    // yang memiliki icon dan tulisan.
                    child: ElevatedButton.icon(

                      // ===============================================
                      // KETIKA TOMBOL LOGOUT DITEKAN
                      // ===============================================

                      onPressed: () {


                        // Navigator digunakan untuk mengatur
                        // perpindahan antar halaman.
                        //
                        // pushAndRemoveUntil berarti:
                        //
                        // 1. Buka halaman LoginScreen
                        // 2. Hapus halaman-halaman sebelumnya
                        // 3. Jangan izinkan user kembali ke halaman
                        //    Profile/Home dengan tombol Back.
                        Navigator.pushAndRemoveUntil(

                          // context memberi tahu Flutter
                          // posisi halaman saat ini.
                          context,


                          // Membuat halaman LoginScreen baru.
                          MaterialPageRoute(

                            builder: (context) => LoginScreen(

                              // Mengirim kembali status Dark Mode.
                              isDarkMode: isDarkMode,

                              // Mengirim fungsi untuk mengganti tema.
                              onToggleTheme: onToggleTheme,

                              // Mengirim bahasa yang sedang digunakan.
                              currentLanguage:
                                  currentLanguage,


                              // ========================================
                              // CATATAN PENTING
                              // ========================================

                              // LoginScreen membutuhkan fungsi
                              // onToggleLanguage.
                              //
                              // Di kode ini diberikan fungsi kosong:
                              //
                              // () {}
                              //
                              // Artinya ketika tombol bahasa
                              // ditekan di LoginScreen setelah logout,
                              // tidak terjadi apa-apa.
                              //
                              // Ini merupakan placeholder.
                              onToggleLanguage: () {},
                            ),
                          ),


                          // ============================================
                          // MENGHAPUS HISTORY NAVIGASI
                          // ============================================

                          // route adalah setiap halaman yang ada
                          // dalam navigation stack.
                          //
                          // () => false berarti:
                          //
                          // "jangan pertahankan route sebelumnya".
                          //
                          // Akibatnya:
                          //
                          // Profile
                          //    ↓
                          // Home
                          //    ↓
                          // Login
                          //
                          // Home dan Profile dihapus dari stack.
                          (route) => false,
                        );
                      },


                      // =================================================
                      // STYLE TOMBOL LOGOUT
                      // =================================================

                      style: ElevatedButton.styleFrom(

                        // Background tombol berwarna merah.
                        //
                        // Merah biasanya digunakan untuk
                        // tindakan seperti Logout/Delete.
                        backgroundColor:
                            Colors.red.shade600,

                        // Warna tulisan dan icon menjadi putih.
                        foregroundColor:
                            Colors.white,

                        // Membuat sudut tombol menjadi bulat.
                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(16),
                        ),
                      ),


                      // Icon logout.
                      icon: const Icon(
                        Icons.logout,
                        size: 28,
                      ),


                      // Tulisan tombol.
                      label: Text(

                        // Bahasa Indonesia:
                        // KELUAR DARI AKUN
                        //
                        // Bahasa Inggris:
                        // LOG OUT
                        isIndo
                            ? 'KELUAR DARI AKUN'
                            : 'LOG OUT',

                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}