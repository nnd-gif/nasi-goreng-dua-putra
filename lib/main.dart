import 'package:aplikasi_saya/chekout.dart';
import 'package:flutter/material.dart';

import 'pesanan_model.dart';
import 'login.dart';
import 'beranda.dart';
import 'cari.dart';
import 'keranjang.dart';


void main() {
  runApp(const NasgorApp());
}

class NasgorApp extends StatelessWidget {
  const NasgorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Nasi Goreng Dua Putra',
      theme: ThemeData(
        useMaterial3: false,
        fontFamily: 'Roboto',
        scaffoldBackgroundColor: appCream,
        colorScheme: ColorScheme.fromSeed(
          seedColor: appOrange,
          primary: appOrange,
        ),
      ),
      home: const MainNavigation(),
    );
  }
}

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() =>
      _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  // STATUS LOGIN
  bool isLoggedIn = false;

  // HALAMAN AKTIF
  String currentPage = 'login';

  // NAVIGASI BAWAH
  int selectedNav = 0;

  // DATA KERANJANG
  final List<CartItem> cartItems = [];

  // ==========================================
  // NAVIGASI HALAMAN
  // ==========================================

  void goToPage(String page) {
    setState(() {
      currentPage = page;
    });
  }

  void navigateBottom(int index) {
    setState(() {
      selectedNav = index;

      if (index == 0) {
        currentPage = 'beranda';
      } else if (index == 1) {
        currentPage = 'keranjang';
      } else if (index == 2) {
        currentPage = 'akun';
      }
    });
  }

  // ==========================================
  // LOGIN
  // ==========================================

  void login(String email, String password) {
  // Akun untuk testing
  const emailBenar = 'nasgor@gmail.com';
  const passwordBenar = '123456';

  // Validasi email kosong
  if (email.isEmpty) {
    tampilkanPesan('Email harus diisi!');
    return;
  }

  // Validasi harus menggunakan Gmail
  if (!email.toLowerCase().endsWith('@gmail.com')) {
    tampilkanPesan('Email harus menggunakan @gmail.com!');
    return;
  }

  // Validasi password kosong
  if (password.isEmpty) {
    tampilkanPesan('Password harus diisi!');
    return;
  }

  // Validasi email dan password
  if (email.toLowerCase() != emailBenar ||
      password != passwordBenar) {
    tampilkanPesan('Email atau password salah!');
    return;
  }

  // Jika email dan password benar
  setState(() {
    isLoggedIn = true;
    currentPage = 'beranda';
    selectedNav = 0;
  });
}

// Fungsi menampilkan pesan error
void tampilkanPesan(String pesan) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(pesan),
      backgroundColor: Colors.red,
      duration: const Duration(seconds: 2),
    ),
  );
}

  void register() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: appCream,
          title: const Text('Daftar Akun'),
          content: const Text(
            'Halaman pendaftaran akun akan dibuat '
            'selanjutnya.',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text(
                'OK',
                style: TextStyle(color: appBrown),
              ),
            ),
          ],
        );
      },
    );
  }

  void forgotPassword() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: appCream,
          title: const Text('Lupa Sandi?'),
          content: const Text(
            'Silakan hubungi admin untuk membantu '
            'mengatur ulang sandi akun.',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text(
                'OK',
                style: TextStyle(color: appBrown),
              ),
            ),
          ],
        );
      },
    );
  }

  // ==========================================
  // KERANJANG
  // ==========================================

  void addToCart(MenuProduct product) {
    setState(() {
      final index = cartItems.indexWhere(
        (item) => item.product.name == product.name,
      );

      if (index != -1) {
        cartItems[index].quantity++;
      } else {
        cartItems.add(
          CartItem(
            product: product,
            quantity: 1,
          ),
        );
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '${product.name} ditambahkan ke keranjang',
        ),
        duration: const Duration(seconds: 1),
        backgroundColor: appBrown,
      ),
    );
  }

  void removeOne(MenuProduct product) {
    setState(() {
      final index = cartItems.indexWhere(
        (item) => item.product.name == product.name,
      );

      if (index != -1) {
        if (cartItems[index].quantity > 1) {
          cartItems[index].quantity--;
        } else {
          cartItems.removeAt(index);
        }
      }
    });
  }

  void deleteProduct(MenuProduct product) {
    setState(() {
      cartItems.removeWhere(
        (item) => item.product.name == product.name,
      );
    });
  }

  // ==========================================
  // CHECKOUT
  // ==========================================

  void openCheckout() {
    setState(() {
      currentPage = 'checkout';
    });
  }

  void backToCart() {
    setState(() {
      currentPage = 'keranjang';
      selectedNav = 1;
    });
  }

  void continuePayment() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: appCream,
          title: const Text(
            'Pembayaran',
            style: TextStyle(
              color: appBrown,
              fontWeight: FontWeight.bold,
            ),
          ),
          content: const Text(
            'Halaman pembayaran akan dilanjutkan '
            'pada tahap berikutnya.',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text(
                'Kembali',
                style: TextStyle(color: appBrown),
              ),
            ),
          ],
        );
      },
    );
  }

  // ==========================================
  // NOTIFIKASI
  // ==========================================

  void notification() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: appCream,
          title: const Text('Notifikasi'),
          content: const Text(
            'Belum ada notifikasi.',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text(
                'Tutup',
                style: TextStyle(color: appBrown),
              ),
            ),
          ],
        );
      },
    );
  }

  // ==========================================
  // AKUN
  // ==========================================

  Widget accountPage() {
    return Scaffold(
      backgroundColor: appCream,

      bottomNavigationBar: OrderBottomNavigation(
        selectedIndex: selectedNav,
        onTap: navigateBottom,
      ),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Akun',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: appBrown,
                ),
              ),

              const SizedBox(height: 25),

              Center(
                child: Column(
                  children: [
                    const CircleAvatar(
                      radius: 45,
                      backgroundColor: appPeach,
                      child: Icon(
                        Icons.person,
                        size: 50,
                        color: appBrown,
                      ),
                    ),

                    const SizedBox(height: 12),

                    const Text(
                      'Pengguna',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: appBrown,
                      ),
                    ),

                    const Text(
                      'Pelanggan Nasi Goreng Dua Putra',
                      style: TextStyle(
                        fontSize: 12,
                        color: appBrown,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              accountMenu(
                Icons.person_outline,
                'Profil Saya',
              ),

              accountMenu(
                Icons.history,
                'Riwayat Pesanan',
              ),

              accountMenu(
                Icons.settings_outlined,
                'Pengaturan',
              ),

              const Spacer(),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    setState(() {
                      isLoggedIn = false;
                      currentPage = 'login';
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: appOrange,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('Keluar'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget accountMenu(
    IconData icon,
    String title,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFF5E5D1),
        borderRadius: BorderRadius.circular(10),
      ),
      child: ListTile(
        leading: Icon(
          icon,
          color: appBrown,
        ),
        title: Text(
          title,
          style: const TextStyle(
            color: appBrown,
            fontSize: 13,
          ),
        ),
        trailing: const Icon(
          Icons.chevron_right,
          color: appBrown,
        ),
        onTap: () {},
      ),
    );
  }

  // ==========================================
  // TAMPILAN UTAMA
  // ==========================================

  @override
  Widget build(BuildContext context) {
    // BELUM LOGIN
    if (!isLoggedIn) {
      return LoginPage(
        onLogin: login,
        onRegister: register,
        onForgotPassword: forgotPassword,
      );
    }

    // HALAMAN BERANDA
    if (currentPage == 'beranda') {
      return BerandaPage(
        onAdd: addToCart,
        onSearch: () {
          goToPage('cari');
        },
        onNotification: notification,
        selectedNav: selectedNav,
        onNavigate: navigateBottom,
      );
    }

    // HALAMAN CARI
    if (currentPage == 'cari') {
      return CariPage(
        onAdd: addToCart,
        selectedNav: selectedNav,
        onNavigate: navigateBottom,
      );
    }

    // HALAMAN KERANJANG
    if (currentPage == 'keranjang') {
      return KeranjangPage(
        items: cartItems,
        onAdd: addToCart,
        onRemoveOne: removeOne,
        onDelete: deleteProduct,
        onCheckout: openCheckout,
        selectedNav: selectedNav,
        onNavigate: navigateBottom,
      );
    }

    // HALAMAN CHECKOUT
    if (currentPage == 'checkout') {
      return CheckoutPage(
        items: cartItems,
        onBack: backToCart,
        onContinuePayment: continuePayment,
        selectedNav: selectedNav,
        onNavigate: navigateBottom,
      );
    }

    // HALAMAN AKUN
    if (currentPage == 'akun') {
      return accountPage();
    }

    // DEFAULT
    return BerandaPage(
      onAdd: addToCart,
      onSearch: () {
        goToPage('cari');
      },
      onNotification: notification,
      selectedNav: selectedNav,
      onNavigate: navigateBottom,
    );
  }
}