// ============================================================
// IMPORT
// ============================================================

// Mengambil library Material dari Flutter.
// Library ini menyediakan komponen UI seperti:
// Scaffold, AppBar, Text, Icon, Card, GridView,
// CircleAvatar, dan banyak komponen lainnya.
import 'package:flutter/material.dart';

// Mengambil ProfileScreen dari file profile_screen.dart.
//
// File ini diperlukan karena dari HomeScreen,
// kita bisa membuka halaman ProfileScreen.
import 'profile_screen.dart';


// ============================================================
// HOMESCREEN
// ============================================================

// HomeScreen adalah halaman utama aplikasi TIKITOKO.
//
// StatelessWidget berarti:
// tampilan HomeScreen sendiri tidak memiliki state
// yang berubah secara internal.
//
// Data seperti username, bahasa, dan Dark Mode
// dikirim dari widget/halaman sebelumnya.
class HomeScreen extends StatelessWidget {


  // ==========================================================
  // DATA YANG DITERIMA DARI HALAMAN SEBELUMNYA
  // ==========================================================

  // Menyimpan apakah aplikasi sedang menggunakan Dark Mode.
  final bool isDarkMode;

  // Fungsi untuk mengganti Dark Mode / Light Mode.
  final VoidCallback onToggleTheme;

  // Menyimpan bahasa yang sedang digunakan.
  //
  // 'id' = Indonesia
  // 'en' = English
  final String currentLanguage;

  // Fungsi untuk mengganti bahasa.
  final VoidCallback onToggleLanguage;

  // Username pengguna yang berhasil login.
  //
  // Contohnya:
  // "admin"
  //
  // Data ini nantinya ditampilkan di halaman utama.
  final String username;


  // ==========================================================
  // CONSTRUCTOR
  // ==========================================================

  // Constructor digunakan ketika kita membuat HomeScreen.
  //
  // Semua data di bawah ini wajib dikirim
  // karena menggunakan "required".
  const HomeScreen({
    super.key,

    required this.isDarkMode,
    required this.onToggleTheme,
    required this.currentLanguage,
    required this.onToggleLanguage,
    required this.username,
  });


  // ==========================================================
  // BUILD
  // ==========================================================

  // build() bertugas membuat tampilan HomeScreen.
  @override
  Widget build(BuildContext context) {


    // Mengecek bahasa yang sedang digunakan.
    //
    // Kalau currentLanguage == 'id',
    // berarti menggunakan Bahasa Indonesia.
    //
    // Contoh:
    //
    // currentLanguage = 'id'
    // isIndo = true
    //
    // currentLanguage = 'en'
    // isIndo = false
    final isIndo = currentLanguage == 'id';


    // Mengambil Theme aplikasi yang sedang aktif.
    //
    // Dengan theme kita bisa mendapatkan:
    // - warna utama
    // - warna background
    // - style text
    // - dan pengaturan tampilan lainnya.
    final theme = Theme.of(context);


    // ========================================================
    // SCAFFOLD
    // ========================================================

    // Scaffold adalah kerangka dasar halaman Flutter.
    //
    // Biasanya terdiri dari:
    // AppBar
    // Body
    // FloatingActionButton
    // Drawer
    // dan sebagainya.
    return Scaffold(


      // ======================================================
      // APP BAR
      // ======================================================

      appBar: AppBar(

        // Judul yang berada di sebelah kiri AppBar.
        title: const Text(
          'TIKITOKO',

          style: TextStyle(
            // Membuat tulisan menjadi tebal.
            fontWeight: FontWeight.bold,

            // Memberikan sedikit jarak antar huruf.
            letterSpacing: 1.0,
          ),
        ),


        // actions berisi tombol-tombol yang berada
        // di sebelah kanan AppBar.
        actions: [


          // ==================================================
          // TOMBOL BAHASA
          // ==================================================

          TextButton(

            // Ketika tombol ditekan,
            // jalankan fungsi untuk mengganti bahasa.
            onPressed: onToggleLanguage,

            // Tulisan tombol.
            child: Text(

              // Kalau Bahasa Indonesia:
              // ID 🇮🇩
              //
              // Kalau Bahasa Inggris:
              // EN 🇺🇸
              isIndo ? 'ID 🇮🇩' : 'EN 🇺🇸',

              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ),


          // ==================================================
          // TOMBOL DARK MODE
          // ==================================================

          IconButton(

            // Ketika tombol ditekan,
            // jalankan fungsi mengganti tema.
            onPressed: onToggleTheme,

            // Menentukan icon berdasarkan kondisi Dark Mode.
            //
            // Jika Dark Mode aktif:
            // tampilkan matahari.
            //
            // Jika Light Mode aktif:
            // tampilkan bulan.
            icon: Icon(
              isDarkMode
                  ? Icons.wb_sunny
                  : Icons.nightlight_round,
            ),

            // Tooltip muncul ketika tombol di-hover
            // atau pada beberapa perangkat ketika ditekan lama.
            tooltip: isIndo
                ? 'Ganti Tampilan'
                : 'Toggle Theme',
          ),


          // ==================================================
          // TOMBOL PROFILE
          // ==================================================

          // Padding digunakan untuk memberikan jarak
          // antara tombol profile dengan tepi kanan layar.
          Padding(
            padding: const EdgeInsets.only(right: 8.0),

            child: IconButton(

              // Icon utama tombol adalah CircleAvatar.
              //
              // CircleAvatar biasanya digunakan untuk:
              // - foto profile
              // - avatar
              // - icon user
              icon: CircleAvatar(

                // Warna background avatar menggunakan
                // warna utama aplikasi.
                backgroundColor:
                    theme.colorScheme.primary,

                // Icon orang berwarna putih.
                child: const Icon(
                  Icons.person,
                  color: Colors.white,
                ),
              ),

              // Ukuran tombol/icon.
              iconSize: 32,

              // Tooltip untuk tombol profile.
              tooltip: isIndo
                  ? 'Lihat Profil'
                  : 'View Profile',


              // ------------------------------------------------
              // KETIKA PROFILE DITEKAN
              // ------------------------------------------------

              onPressed: () {

                // Navigator digunakan untuk berpindah halaman.

                // push berarti:
                //
                // HomeScreen
                //      ↓
                // ProfileScreen
                //
                // HomeScreen tetap berada di bawah.
                // Jadi user bisa menekan tombol Back
                // untuk kembali ke HomeScreen.
                Navigator.push(

                  // context adalah informasi mengenai
                  // posisi widget ini di dalam struktur aplikasi.
                  context,

                  // MaterialPageRoute membuat perpindahan
                  // halaman dengan gaya Material Design.
                  MaterialPageRoute(

                    // builder membuat halaman baru.
                    builder: (context) => ProfileScreen(

                      // Mengirim username ke ProfileScreen.
                      username: username,

                      // Mengirim bahasa saat ini.
                      currentLanguage: currentLanguage,

                      // Mengirim status Dark Mode.
                      isDarkMode: isDarkMode,

                      // Mengirim fungsi untuk mengganti tema.
                      onToggleTheme: onToggleTheme,
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),


      // ======================================================
      // BODY
      // ======================================================

      body: SafeArea(

        // SafeArea memastikan konten tidak tertutup
        // oleh bagian layar seperti status bar/notch.
        child: SingleChildScrollView(

          // Memberikan jarak 20 pixel dari semua sisi.
          padding: const EdgeInsets.all(20.0),

          // Column menyusun widget dari atas ke bawah.
          child: Column(

            // Membuat isi Column rata kiri.
            crossAxisAlignment:
                CrossAxisAlignment.start,

            children: [


              // =================================================
              // KARTU SAPAAN USER
              // =================================================

              Card(

                // Memberikan efek bayangan.
                elevation: 4,

                // Membuat sudut Card menjadi bulat.
                shape: RoundedRectangleBorder(
                  borderRadius:
                      BorderRadius.circular(20),
                ),

                // Background Card menggunakan
                // warna primaryContainer dari Theme.
                color: theme.colorScheme.primaryContainer,


                // Isi Card.
                child: Padding(

                  // Memberikan ruang 20 pixel
                  // antara isi dengan tepi Card.
                  padding: const EdgeInsets.all(20.0),

                  // Row menyusun widget secara horizontal.
                  child: Row(
                    children: [


                      // ------------------------------------------------
                      // ICON SAPAAN
                      // ------------------------------------------------

                      const CircleAvatar(

                        // Radius 30 berarti ukuran lingkarannya.
                        radius: 30,

                        // Icon tangan melambaikan tangan.
                        child: Icon(
                          Icons.waving_hand,
                          size: 30,
                        ),
                      ),


                      // Jarak antara avatar dengan tulisan.
                      const SizedBox(width: 16),


                      // =================================================
                      // TEKS SAPAAN
                      // =================================================

                      // Expanded membuat bagian tulisan
                      // menggunakan ruang yang tersisa.
                      //
                      // Ini berguna agar tulisan tidak
                      // keluar dari layar.
                      Expanded(

                        child: Column(

                          // Tulisan rata kiri.
                          crossAxisAlignment:
                              CrossAxisAlignment.start,

                          children: [


                            // ------------------------------------------------
                            // NAMA USER
                            // ------------------------------------------------

                            Text(

                              // String interpolation digunakan
                              // untuk memasukkan variable ke dalam String.
                              //
                              // Jika username = admin:
                              //
                              // "Halo, admin!"
                              //
                              // Jika bahasa Inggris:
                              //
                              // "Hello, admin!"
                              isIndo
                                  ? 'Halo, $username!'
                                  : 'Hello, $username!',

                              style: theme.textTheme.titleLarge
                                  ?.copyWith(
                                fontWeight:
                                    FontWeight.bold,
                              ),
                            ),


                            const SizedBox(height: 4),


                            // ------------------------------------------------
                            // DESKRIPSI
                            // ------------------------------------------------

                            Text(

                              // Teks berubah berdasarkan bahasa.
                              isIndo
                                  ? 'Selamat berbelanja dengan mudah & nyaman.'
                                  : 'Enjoy easy & comfortable shopping.',

                              style:
                                  theme.textTheme.bodyMedium,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),


              // Memberikan jarak 24 pixel.
              const SizedBox(height: 24),


              // =================================================
              // JUDUL MENU UTAMA
              // =================================================

              Text(

                // Bahasa Indonesia / Inggris.
                isIndo
                    ? 'Layanan Utama'
                    : 'Main Services',

                style: theme.textTheme.titleLarge,
              ),


              const SizedBox(height: 16),


              // =================================================
              // GRID MENU
              // =================================================

              // LayoutBuilder digunakan untuk mengetahui
              // ukuran ruang yang tersedia.
              //
              // Ini sangat berguna untuk membuat UI responsive.
              LayoutBuilder(

                // constraints berisi informasi tentang
                // ukuran area yang tersedia.
                builder: (context, constraints) {


                  // Menentukan jumlah kolom berdasarkan
                  // lebar layar.
                  //
                  // Kalau lebar > 600 pixel:
                  // 4 kolom
                  //
                  // Kalau lebar <= 600 pixel:
                  // 2 kolom
                  //
                  // Jadi:
                  //
                  // HP      → 2 kolom
                  // Tablet  → 4 kolom
                  // Desktop → 4 kolom
                  int crossAxisCount =
                      constraints.maxWidth > 600
                          ? 4
                          : 2;


                  // GridView digunakan untuk membuat
                  // susunan kotak seperti grid.
                  return GridView.count(

                    // Karena GridView berada di dalam
                    // SingleChildScrollView,
                    // kita membuat GridView mengikuti
                    // tinggi isinya sendiri.
                    shrinkWrap: true,

                    // Menonaktifkan scroll dari GridView.
                    //
                    // Scroll akan ditangani oleh
                    // SingleChildScrollView di luar.
                    physics:
                        const NeverScrollableScrollPhysics(),

                    // Jumlah kolom.
                    crossAxisCount:
                        crossAxisCount,

                    // Jarak antar kolom.
                    crossAxisSpacing: 16,

                    // Jarak antar baris.
                    mainAxisSpacing: 16,


                    // =================================================
                    // KARTU-KARTU MENU
                    // =================================================

                    children: [


                      // ------------------------------------------------
                      // MENU BELANJA
                      // ------------------------------------------------

                      _buildFeatureCard(

                        // context digunakan oleh widget
                        // untuk berinteraksi dengan Flutter.
                        context,

                        // Icon toko.
                        icon:
                            Icons.storefront_rounded,

                        // Warna icon.
                        color: Colors.orange,

                        // Judul.
                        title:
                            isIndo ? 'Belanja' : 'Shop',

                        // Subjudul.
                        subtitle:
                            isIndo
                                ? 'Lihat Produk'
                                : 'View Items',
                      ),


                      // ------------------------------------------------
                      // MENU PESANAN
                      // ------------------------------------------------

                      _buildFeatureCard(
                        context,

                        icon:
                            Icons.receipt_long_rounded,

                        color: Colors.blue,

                        title:
                            isIndo ? 'Pesanan' : 'Orders',

                        subtitle:
                            isIndo ? 'Riwayat' : 'History',
                      ),


                      // ------------------------------------------------
                      // MENU DOMPET
                      // ------------------------------------------------

                      _buildFeatureCard(
                        context,

                        icon:
                            Icons.account_balance_wallet_rounded,

                        color: Colors.green,

                        title:
                            isIndo ? 'Dompet' : 'Wallet',

                        subtitle:
                            isIndo
                                ? 'Saldo Rp 500k'
                                : 'Balance \$350',
                      ),


                      // ------------------------------------------------
                      // MENU BANTUAN
                      // ------------------------------------------------

                      _buildFeatureCard(
                        context,

                        icon:
                            Icons.support_agent_rounded,

                        color: Colors.purple,

                        title:
                            isIndo ? 'Bantuan' : 'Help',

                        subtitle:
                            isIndo
                                ? 'Layanan 24/7'
                                : 'Support 24/7',
                      ),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }


  // ============================================================
  // HELPER WIDGET
  // ============================================================

  // Fungsi ini digunakan untuk membuat kartu menu.
  //
  // Daripada kita menulis Card yang sama berkali-kali,
  // kita membuat satu fungsi yang bisa digunakan berulang kali.
  //
  // Misalnya:
  //
  // _buildFeatureCard(...)
  //
  // bisa menghasilkan:
  //
  // [ Belanja ]
  // [ Pesanan ]
  // [ Dompet  ]
  // [ Bantuan  ]
  //
  // Konsep ini disebut "reusable component"
  // atau komponen yang dapat digunakan kembali.
  Widget _buildFeatureCard(
    BuildContext context, {

    // Icon yang ingin digunakan.
    required IconData icon,

    // Warna icon.
    required Color color,

    // Judul kartu.
    required String title,

    // Teks kecil di bawah judul.
    required String subtitle,
  }) {


    // ==========================================================
    // CARD
    // ==========================================================

    return Card(

      // Bayangan kartu.
      elevation: 3,

      // Membuat sudut kartu bulat.
      shape: RoundedRectangleBorder(
        borderRadius:
            BorderRadius.circular(20),
      ),


      // ========================================================
      // INKWELL
      // ========================================================

      // InkWell membuat widget bisa menerima sentuhan.
      //
      // Biasanya digunakan untuk membuat efek klik
      // pada Card atau area tertentu.
      child: InkWell(

        // Agar efek sentuhan mengikuti
        // bentuk sudut Card.
        borderRadius:
            BorderRadius.circular(20),


        // ======================================================
        // KETIKA KARTU DIKLIK
        // ======================================================

        onTap: () {

          // ScaffoldMessenger digunakan untuk menampilkan
          // SnackBar.
          //
          // SnackBar adalah pesan kecil yang muncul
          // sementara di bagian bawah layar.
          ScaffoldMessenger.of(context).showSnackBar(

            SnackBar(

              // Menampilkan judul fitur.
              //
              // Contoh:
              //
              // "Belanja - Feature Coming Soon!"
              //
              // Artinya fitur tersebut belum dibuat.
              content: Text(
                '$title - Feature Coming Soon!',
              ),
            ),
          );
        },


        // ======================================================
        // ISI CARD
        // ======================================================

        child: Padding(

          // Memberikan ruang di dalam Card.
          padding: const EdgeInsets.all(16.0),

          // Column menyusun isi Card
          // dari atas ke bawah.
          child: Column(

            // Membuat semua isi berada di tengah
            // secara vertikal.
            mainAxisAlignment:
                MainAxisAlignment.center,

            children: [


              // =================================================
              // ICON FITUR
              // =================================================

              Container(

                // Jarak antara icon dengan lingkaran background.
                padding: const EdgeInsets.all(12),

                decoration: BoxDecoration(

                  // Membuat background icon menjadi
                  // versi transparan dari warna icon.
                  color: color.withOpacity(0.15),

                  // Membuat background menjadi lingkaran.
                  shape: BoxShape.circle,
                ),

                // Icon fitur.
                child: Icon(

                  // Icon ditentukan ketika fungsi dipanggil.
                  icon,

                  // Ukuran icon.
                  size: 36,

                  // Warna icon.
                  color: color,
                ),
              ),


              const SizedBox(height: 12),


              // =================================================
              // JUDUL FITUR
              // =================================================

              Text(

                // Judul ditentukan ketika
                // _buildFeatureCard dipanggil.
                title,

                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),

                // Membuat teks berada di tengah.
                textAlign: TextAlign.center,
              ),


              const SizedBox(height: 4),


              // =================================================
              // SUBJUDUL FITUR
              // =================================================

              Text(
                subtitle,

                style: TextStyle(
                  fontSize: 14,

                  // Warna abu-abu.
                  color: Colors.grey.shade600,
                ),

                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}