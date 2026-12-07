
import 'package:flutter/material.dart';

import 'pesanan_model.dart';
import 'login.dart';
import 'beranda.dart';
import 'cari.dart';
import 'detail_menu.dart' as detail;
import 'keranjang.dart';
import 'chekout.dart';
import 'akun.dart';
import 'notifikasi.dart';
import 'lupa_sandi.dart' as lupa;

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
        scaffoldBackgroundColor: appCream,
        colorScheme: ColorScheme.fromSeed(
          seedColor: appBrown,
        ),
        useMaterial3: false,
        fontFamily: 'Roboto',
      ),
      home: const MainNavigation(),
    );
  }
}

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  String currentPage = 'login';
  String notificationReturnPage = 'beranda';

  int selectedNav = 0;

  MenuProduct? selectedProduct;

  final List<CartItem> cartItems = [];

  // LOGIN
  void loginSuccess(String email, String password) {
    setState(() {
      currentPage = 'beranda';
      selectedNav = 0;
    });
  }

  void registerMessage() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Fitur pendaftaran belum tersedia.'),
      ),
    );
  }

  void openForgotPassword() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const lupa.LupaSandiPage(),
      ),
    );
  }

  void logout() {
    setState(() {
      currentPage = 'login';
      selectedNav = 0;
      selectedProduct = null;
    });
  }

  // NAVIGASI BAWAH
  void navigateBottom(int index) {
    setState(() {
      selectedNav = index;
      selectedProduct = null;

      if (index == 0) {
        currentPage = 'beranda';
      } else if (index == 1) {
        currentPage = 'keranjang';
      } else if (index == 2) {
        currentPage = 'akun';
      }
    });
  }

  // BERANDA DAN CARI
  void openSearch() {
    setState(() {
      currentPage = 'cari';
      selectedNav = 0;
    });
  }

  // NOTIFIKASI
  void openNotification() {
    setState(() {
      notificationReturnPage = 'beranda';
      currentPage = 'notifikasi';
    });
  }

  void openNotificationFromAccount() {
    setState(() {
      notificationReturnPage = 'akun';
      currentPage = 'notifikasi';
    });
  }

  void backFromNotification() {
    setState(() {
      currentPage = notificationReturnPage;
      selectedNav =
          notificationReturnPage == 'akun' ? 2 : 0;
    });
  }

  // KERANJANG
  void addToCart(MenuProduct product) {
    setState(() {
      final index = cartItems.indexWhere(
        (item) => item.product.name == product.name,
      );

      if (index >= 0) {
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
        backgroundColor: appBrown,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void removeOne(MenuProduct product) {
    setState(() {
      final index = cartItems.indexWhere(
        (item) => item.product.name == product.name,
      );

      if (index >= 0) {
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

  // DETAIL MENU
  void openDetail(MenuProduct product) {
    setState(() {
      selectedProduct = product;
      currentPage = 'detail';
    });
  }

  void backFromDetail() {
    setState(() {
      selectedProduct = null;
      currentPage = 'cari';
      selectedNav = 0;
    });
  }

  // CHECKOUT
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

  // TAMPILAN HALAMAN
  @override
  Widget build(BuildContext context) {
    // LOGIN
    if (currentPage == 'login') {
      return LoginPage(
        onLogin: loginSuccess,
        onRegister: registerMessage,
        onForgotPassword: openForgotPassword,
      );
    }

    // BERANDA
    if (currentPage == 'beranda') {
      return BerandaPage(
        onAdd: addToCart,
        onSearch: openSearch,
        onNotification: openNotification,
        selectedNav: selectedNav,
        onNavigate: navigateBottom, onOpenDetail: (MenuProduct value) {  },
      );
    }

    // CARI
    if (currentPage == 'cari') {
      return CariPage(
        onAdd: addToCart,
        onOpenDetail: openDetail,
        selectedNav: selectedNav,
        onNavigate: navigateBottom,
      );
    }

    // DETAIL MENU
    if (currentPage == 'detail' && selectedProduct != null) {
      return detail.DetailMenuPage(
        product: selectedProduct!,
        onAdd: addToCart,
        onBack: backFromDetail,
        onNavigate: navigateBottom,
      );
    }

    // KERANJANG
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

    // CHECKOUT
    if (currentPage == 'checkout') {
      return CheckoutPage(
        items: cartItems,
        onBack: backToCart,
        onContinuePayment: () {},
        selectedNav: selectedNav,
        onNavigate: navigateBottom,
      );
    }

    // AKUN
    if (currentPage == 'akun') {
      return AkunPage(
        selectedNav: selectedNav,
        onNavigate: navigateBottom,
        onLogout: logout,
        onNotification: openNotificationFromAccount,
      );
    }

    // NOTIFIKASI
    if (currentPage == 'notifikasi') {
      return NotifikasiPage(
        selectedNav: selectedNav,
        onNavigate: navigateBottom,
        onBack: backFromNotification,
      );
    }

    // HALAMAN CADANGAN
    return const Scaffold(
      body: Center(
        child: CircularProgressIndicator(),
      ),
    );
  }
}
