import 'package:flutter/material.dart';

import 'pesanan_model.dart';

class BerandaPage extends StatelessWidget {
  final ValueChanged<MenuProduct> onAdd;
  final VoidCallback onSearch;
  final VoidCallback onNotification;

  final int selectedNav;
  final ValueChanged<int> onNavigate;

  const BerandaPage({
    super.key,
    required this.onAdd,
    required this.onSearch,
    required this.onNotification,
    this.selectedNav = 0,
    required this.onNavigate,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appCream,

      // NAVIGASI BAWAH
      bottomNavigationBar: OrderBottomNavigation(
        selectedIndex: selectedNav,
        onTap: onNavigate,
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 15, 16, 15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // HEADER
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Halo',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),

                      Text(
                        'Mau makan nasi goreng apa hari ini?',
                        style: TextStyle(fontSize: 10, color: Colors.black54),
                      ),
                    ],
                  ),

                  // NOTIFIKASI
                  IconButton(
                    onPressed: onNotification,
                    icon: const Icon(
                      Icons.notifications_none,
                      size: 25,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 15),

              // SEARCH
              searchBar(),

              const SizedBox(height: 15),

              // BANNER
              banner(),

              const SizedBox(height: 18),

              // KATEGORI
              categorySection(),

              const SizedBox(height: 18),

              // MENU POPULER
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Menu Populer',
                    style: TextStyle(
                      color: appBrown,
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  // LIHAT SEMUA
                  InkWell(
                    onTap: onSearch,
                    child: const Row(
                      children: [
                        Text(
                          'Lihat Semua',
                          style: TextStyle(color: appBrown, fontSize: 11),
                        ),

                        Icon(Icons.chevron_right, color: appBrown, size: 18),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 10),

              // KARTU MENU
              popularMenu(),
            ],
          ),
        ),
      ),
    );
  }

  // ==========================================
  // SEARCH BAR
  // ==========================================

  Widget searchBar() {
    return InkWell(
      onTap: onSearch,
      borderRadius: BorderRadius.circular(9),
      child: Container(
        height: 42,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(9),
        ),
        child: const Row(
          children: [
            Icon(Icons.search, color: Colors.black, size: 22),

            SizedBox(width: 8),

            Text(
              'Cari nasi goreng...',
              style: TextStyle(fontSize: 13, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }

  // ==========================================
  // BANNER
  // ==========================================

  Widget banner() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: SizedBox(
        width: double.infinity,
        height: 145,
        child: Stack(
          children: [
            // GAMBAR BANNER
            Positioned.fill(
              child: Image.asset(
                'assets/banner.jpeg',
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(color: appBrown);
                },
              ),
            ),

            // OVERLAY
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                    colors: [
                      Colors.black.withOpacity(0.60),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),

            // TEXT BANNER
            const Positioned(
              left: 12,
              top: 15,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Nasi Goreng\nDua Putra',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 17,
                      fontStyle: FontStyle.italic,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 5),

                  Text(
                    'Rasa yang membuat\nkangen selalu',
                    style: TextStyle(color: Colors.white, fontSize: 9),
                  ),
                ],
              ),
            ),

            // JAM BUKA
            Positioned(
              left: 10,
              bottom: 10,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: appCream,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  'Jam Buka : 17.00 - 23.00',
                  style: TextStyle(
                    color: appBrown,
                    fontSize: 8,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ==========================================
  // KATEGORI
  // ==========================================

  Widget categorySection() {
    final names = ['Semua', 'Original', 'Mie', 'Spesial'];

    final icons = [
      Icons.qr_code_scanner,
      Icons.soup_kitchen,
      Icons.tapas,
      Icons.star,
    ];

    return Row(
      children: List.generate(4, (i) {
        return Expanded(
          child: Column(
            children: [
              Container(
                width: 47,
                height: 46,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x18000000),
                      blurRadius: 4,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: Icon(icons[i], color: appBrown, size: 25),
              ),

              const SizedBox(height: 5),

              Text(
                names[i],
                style: const TextStyle(
                  color: appBrown,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        );
      }),
    );
  }

  // ==========================================
  // MENU POPULER
  // ==========================================

  Widget popularMenu() {
    final products = nasgorProducts.take(2).toList();

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: products.map((product) {
        return Expanded(
          child: Container(
            margin: const EdgeInsets.only(right: 7, left: 7),
            decoration: BoxDecoration(
              color: const Color(0xFFF5E5D1),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: const Color(0xFFD8C2A9)),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x18000000),
                  blurRadius: 3,
                  offset: Offset(0, 2),
                ),
              ],
            ),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // FOTO MAKANAN
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(9),
                  ),
                  child: productImage(
                    product.image,
                    width: double.infinity,
                    height: 105,
                  ),
                ),

                // DETAIL MENU
                Padding(
                  padding: const EdgeInsets.fromLTRB(7, 7, 6, 6),
                  child: Row(
                    children: [
                      // NAMA DAN HARGA
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              product.name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: Colors.black,
                                fontSize: 10,
                              ),
                            ),

                            const SizedBox(height: 3),

                            Text(
                              product.priceLabel,
                              style: const TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                                fontSize: 10,
                              ),
                            ),
                          ],
                        ),
                      ),

                      // TOMBOL TAMBAH
                      InkWell(
                        onTap: () {
                          onAdd(product);
                        },
                        child: Container(
                          width: 25,
                          height: 25,
                          decoration: const BoxDecoration(
                            color: appOrange,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.add,
                            color: Colors.white,
                            size: 19,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}
