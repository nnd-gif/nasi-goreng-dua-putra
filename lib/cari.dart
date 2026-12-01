import 'package:flutter/material.dart';
import 'package:aplikasi_saya/pesanan_model.dart';

class CariPage extends StatefulWidget {
  final void Function(int index) onNavigate;
  final void Function(MenuProduct product) onAdd;
  final int selectedNav;

  const CariPage({
    super.key,
    required this.onNavigate,
    required this.onAdd,
    required this.selectedNav,
  });

  @override
  State<CariPage> createState() => _CariPageState();
}

class _CariPageState extends State<CariPage> {
  final TextEditingController searchController = TextEditingController();

  final Color appCream = const Color(0xFFF7E6CE);
  final Color appBrown = const Color(0xFF6B3515);
  final Color appOrange = const Color(0xFFC87922);

  // Daftar menu
  final List<Map<String, dynamic>> menus = [
    {
      'name': 'Nasi Goreng',
      'price': 12000,
      'category': 'Original',
      'image': 'assets/nasgor telur.png',
    },
    {
      'name': 'Nasi Goreng Mawut',
      'price': 12000,
      'category': 'Mie',
      'image': 'assets/mawut.png',
    },
    {
      'name': 'Bakmi Goreng',
      'price': 12000,
      'category': 'Mie',
      'image': 'assets/bakmi.png',
    },
    {
      'name': 'Bakmi + Telur',
      'price': 16000,
      'category': 'Mie',
      'image': 'assets/bakmi telur.png',
    },
    {
      'name': 'Nasi Goreng + Telur',
      'price': 16000,
      'category': 'Original',
      'image': 'assets/nasi goreng biasa.png',
    },
  ];

  String selectedCategory = 'Semua';

  List<Map<String, dynamic>> get filteredMenus {
    String searchText = searchController.text.toLowerCase();

    return menus.where((menu) {
      bool cocokNama = menu['name'].toString().toLowerCase().contains(
        searchText,
      );

      bool cocokKategori =
          selectedCategory == 'Semua' || menu['category'] == selectedCategory;

      return cocokNama && cocokKategori;
    }).toList();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appCream,

      // Tidak menggunakan bottomNavigationBar.
      // Navigasi bawah sudah diatur oleh main_navigation.dart.
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // SEARCH BAR
              TextField(
                controller: searchController,
                onChanged: (value) {
                  setState(() {});
                },
                decoration: InputDecoration(
                  hintText: 'Cari nasi goreng...',
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: searchController.text.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.close),
                          onPressed: () {
                            searchController.clear();
                            setState(() {});
                          },
                        )
                      : null,
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.symmetric(vertical: 12),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // PENCARIAN TERAKHIR
              Text(
                'Pencarian Terakhir',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                  color: appBrown,
                ),
              ),

              const SizedBox(height: 10),

              Wrap(
                spacing: 8,
                children: [
                  _historyChip('nasi goreng'),
                  _historyChip('nasi goreng mawut'),
                ],
              ),

              const SizedBox(height: 20),

              // KATEGORI
              Text(
                'Kategori',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                  color: appBrown,
                ),
              ),

              const SizedBox(height: 12),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _categoryButton('Semua', Icons.qr_code_2),
                  _categoryButton('Original', Icons.rice_bowl),
                  _categoryButton('Mie', Icons.ramen_dining),
                  _categoryButton('Spesial', Icons.star),
                ],
              ),

              const SizedBox(height: 20),

              // HASIL PENCARIAN
              Text(
                'Hasil Pencarian',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                  color: appBrown,
                ),
              ),

              const SizedBox(height: 10),

              // LIST MENU
              Expanded(
                child: filteredMenus.isEmpty
                    ? const Center(child: Text('Menu tidak ditemukan'))
                    : ListView.builder(
                        itemCount: filteredMenus.length,
                        itemBuilder: (context, index) {
                          final menu = filteredMenus[index];

                          return _buildMenuItem(menu);
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // CHIP PENCARIAN TERAKHIR
  Widget _historyChip(String text) {
    return GestureDetector(
      onTap: () {
        searchController.text = text;
        setState(() {});
      },
      child: Chip(
        label: Text(text, style: TextStyle(color: appBrown)),
        backgroundColor: const Color(0xFFE6CFC4),
        side: BorderSide.none,
      ),
    );
  }

  // TOMBOL KATEGORI
  Widget _categoryButton(String category, IconData icon) {
    bool isSelected = selectedCategory == category;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedCategory = category;
        });
      },
      child: Column(
        children: [
          Container(
            width: 55,
            height: 55,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isSelected ? appOrange : Colors.transparent,
                width: 2,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: 5,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Icon(icon, color: appBrown, size: 25),
          ),
          const SizedBox(height: 5),
          Text(
            category,
            style: TextStyle(
              color: appBrown,
              fontSize: 11,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }

  // ITEM MENU
  Widget _buildMenuItem(Map<String, dynamic> menu) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF8ED),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // GAMBAR MENU
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.asset(
              menu['image'],
              width: 75,
              height: 65,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: 75,
                  height: 65,
                  color: Colors.grey[300],
                  child: const Icon(Icons.restaurant),
                );
              },
            ),
          ),

          const SizedBox(width: 12),

          // NAMA DAN HARGA
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  menu['name'],
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  'Rp ${menu['price']}',
                  style: TextStyle(fontSize: 12, color: appBrown),
                ),
              ],
            ),
          ),

          // TOMBOL TAMBAH
          IconButton(
            onPressed: () {
              // Mengirim menu ke keranjang
              widget.onAdd(
                MenuProduct(
                  name: menu['name'],
                  price: menu['price'],
                  priceLabel: '',
                  image: '',
                  category: '',
                ),
              );

              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('${menu['name']} ditambahkan ke keranjang'),
                  duration: const Duration(seconds: 1),
                ),
              );
            },
            icon: Icon(Icons.add_circle, color: appOrange, size: 30),
          ),
        ],
      ),
    );
  }
}
