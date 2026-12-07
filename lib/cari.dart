
import 'package:flutter/material.dart';
import 'pesanan_model.dart';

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

  String selectedCategory = 'Semua';

  final Color cream = const Color(0xFFF8E7D2);
  final Color brown = const Color(0xFF6B3515);
  final Color orange = const Color(0xFFC77A24);

  final List<Map<String, dynamic>> menus = [
    {
      'name': 'Nasi Goreng',
      'price': 12000,
      'image': 'assets/nasi goreng biasa.png',
      'category': 'Original',
    },
    {
      'name': 'Nasi Goreng Mawut',
      'price': 12000,
      'image': 'assets/nasgor telur.png',
      'category': 'Mie',
    },
    {
      'name': 'Bakmi Goreng',
      'price': 12000,
      'image': 'assets/bakmiegoreng.png',
      'category': 'Mie',
    },
    {
      'name': 'Bakmi + Telur',
      'price': 16000,
      'image': 'assets/bakmietelur.png',
      'category': 'Original',
    },
    {
      'name': 'Nasi Goreng + Telur',
      'price': 16000,
      'image': 'assets/nasi goreng biasa.png',
      'category': 'Spesial',
    },
  ];

  List<Map<String, dynamic>> get filteredMenus {
    return menus.where((menu) {
      final nama = menu['name'].toString().toLowerCase();
      final keyword = searchController.text.toLowerCase();

      final cocokNama = nama.contains(keyword);

      final cocokKategori = selectedCategory == 'Semua' ||
          menu['category'] == selectedCategory;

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
    return Material(
      color: cream,
      child: SafeArea(
        child: Column(
          children: [
            // =========================
            // HEADER
            // =========================
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
              child: Row(
                children: [
                  Material(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(12),
                      onTap: () => widget.onNavigate(0),
                      child: Padding(
                        padding: const EdgeInsets.all(10),
                        child: Icon(
                          Icons.arrow_back,
                          color: brown,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 12),

                  Text(
                    'Cari Menu',
                    style: TextStyle(
                      color: brown,
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                    ),
                  ),
                ],
              ),
            ),

            // =========================
            // KOLOM PENCARIAN
            // =========================
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 8,
              ),
              child: TextField(
                controller: searchController,
                onChanged: (value) {
                  setState(() {});
                },
                decoration: InputDecoration(
                  hintText: 'Cari nasi goreng...',
                  prefixIcon: const Icon(Icons.search),

                  suffixIcon: searchController.text.isNotEmpty
                      ? IconButton(
                          onPressed: () {
                            searchController.clear();
                            setState(() {});
                          },
                          icon: const Icon(Icons.close),
                        )
                      : null,

                  filled: true,
                  fillColor: Colors.white,

                  contentPadding: const EdgeInsets.symmetric(
                    vertical: 14,
                  ),

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),

            // =========================
            // PENCARIAN TERAKHIR
            // =========================
            Padding(
              padding: const EdgeInsets.fromLTRB(
                16,
                8,
                16,
                4,
              ),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Pencarian Terakhir',
                  style: TextStyle(
                    color: brown,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16,
              ),
              child: Wrap(
                spacing: 8,
                children: [
                  _historyChip('nasi goreng'),
                  _historyChip('nasi goreng mawut'),
                ],
              ),
            ),

            // =========================
            // KATEGORI
            // =========================
            Padding(
              padding: const EdgeInsets.fromLTRB(
                16,
                16,
                16,
                8,
              ),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Kategori',
                  style: TextStyle(
                    color: brown,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            SizedBox(
              height: 90,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                ),
                children: [
                  _categoryItem(
                    'Semua',
                    Icons.qr_code,
                    'Semua',
                  ),
                  _categoryItem(
                    'Original',
                    Icons.restaurant,
                    'Original',
                  ),
                  _categoryItem(
                    'Mie',
                    Icons.ramen_dining,
                    'Mie',
                  ),
                  _categoryItem(
                    'Spesial',
                    Icons.star,
                    'Spesial',
                  ),
                ],
              ),
            ),

            // =========================
            // HASIL PENCARIAN
            // =========================
            Padding(
              padding: const EdgeInsets.fromLTRB(
                16,
                12,
                16,
                8,
              ),
              child: Row(
                children: [
                  Text(
                    'Hasil Pencarian',
                    style: TextStyle(
                      color: brown,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),

                  const Spacer(),

                  Text(
                    '${filteredMenus.length} menu',
                    style: TextStyle(
                      color: brown,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),

            // =========================
            // DAFTAR MENU
            // =========================
            Expanded(
              child: filteredMenus.isEmpty
                  ? Center(
                      child: Text(
                        'Menu tidak ditemukan',
                        style: TextStyle(
                          color: brown,
                        ),
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.fromLTRB(
                        16,
                        4,
                        16,
                        12,
                      ),
                      itemCount: filteredMenus.length,
                      itemBuilder: (context, index) {
                        final menu = filteredMenus[index];

                        return _menuCard(menu);
                      },
                    ),
            ),

            // =========================
            // DASHBOARD BAWAH FIGMA
            // =========================
            _bottomDashboard(),
          ],
        ),
      ),
    );
  }

  // =========================
  // PENCARIAN TERAKHIR
  // =========================
  Widget _historyChip(String text) {
    return ActionChip(
      backgroundColor: const Color(0xFFE8CDB4),

      label: Text(
        text,
        style: TextStyle(
          color: brown,
          fontSize: 12,
        ),
      ),

      onPressed: () {
        searchController.text = text;
        setState(() {});
      },
    );
  }

  // =========================
  // KATEGORI
  // =========================
  Widget _categoryItem(
    String label,
    IconData icon,
    String category,
  ) {
    final isSelected = selectedCategory == category;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedCategory = category;
        });
      },

      child: Container(
        width: 76,
        margin: const EdgeInsets.symmetric(
          horizontal: 4,
        ),
        child: Column(
          children: [
            Container(
              width: 55,
              height: 55,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),

                border: Border.all(
                  color: isSelected
                      ? orange
                      : Colors.transparent,
                  width: 2,
                ),
              ),

              child: Icon(
                icon,
                color: brown,
                size: 25,
              ),
            ),

            const SizedBox(height: 5),

            Text(
              label,
              style: TextStyle(
                color: brown,
                fontSize: 11,
                fontWeight: isSelected
                    ? FontWeight.bold
                    : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // =========================
  // KARTU MENU
  // =========================
  Widget _menuCard(Map<String, dynamic> menu) {
    return Container(
      margin: const EdgeInsets.only(
        bottom: 10,
      ),

      padding: const EdgeInsets.all(10),

      decoration: BoxDecoration(
        color: const Color(0xFFFFF9F0),

        borderRadius: BorderRadius.circular(16),

        boxShadow: [
          BoxShadow(
            color: Colors.brown.withValues(alpha: 0.08),
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),

      child: Row(
        children: [
          // GAMBAR MENU
          ClipRRect(
            borderRadius: BorderRadius.circular(12),

            child: SizedBox(
              width: 72,
              height: 72,

              child: menu['image'].toString().isNotEmpty
                  ? Image.asset(
                      menu['image'],
                      fit: BoxFit.cover,

                      errorBuilder: (
                        context,
                        error,
                        stackTrace,
                      ) {
                        return Container(
                          color: const Color(0xFFE8D8C5),

                          child: Icon(
                            Icons.restaurant,
                            color: brown,
                            size: 30,
                          ),
                        );
                      },
                    )
                  : Container(
                      color: const Color(0xFFE8D8C5),

                      child: Icon(
                        Icons.restaurant,
                        color: brown,
                        size: 30,
                      ),
                    ),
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
                  style: TextStyle(
                    color: brown,
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  'Rp ${menu['price']}',
                  style: TextStyle(
                    color: brown,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),

          // TOMBOL TAMBAH
          Material(
            color: orange,
            shape: const CircleBorder(),

            child: InkWell(
              customBorder: const CircleBorder(),

              onTap: () {
                widget.onAdd(
                  MenuProduct(
                    name: menu['name'],
                    price: menu['price'],
                    priceLabel: 'Rp ${menu['price']}',
                    image: menu['image'],
                    category: menu['category'],
                  ),
                );

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      '${menu['name']} ditambahkan ke keranjang',
                    ),
                    duration: const Duration(seconds: 1),
                  ),
                );
              },

              child: const Padding(
                padding: EdgeInsets.all(8),

                child: Icon(
                  Icons.add,
                  color: Colors.white,
                  size: 20,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // =========================
  // DASHBOARD BAWAH
  // =========================
  Widget _bottomDashboard() {
    return Container(
      height: 70,
      width: double.infinity,

      decoration: BoxDecoration(
        color: const Color(0xFFF8E7D2),

        border: Border(
          top: BorderSide(
            color: brown.withValues(alpha: 0.08),
          ),
        ),
      ),

      child: Row(
        children: [
          _navItem(
            icon: Icons.home,
            label: 'Beranda',
            index: 0,
          ),

          _navItem(
            icon: Icons.shopping_cart,
            label: 'Keranjang',
            index: 1,
          ),

          _navItem(
            icon: Icons.person,
            label: 'Akun',
            index: 2,
          ),
        ],
      ),
    );
  }

  // =========================
  // ITEM DASHBOARD
  // =========================
  Widget _navItem({
    required IconData icon,
    required String label,
    required int index,
  }) {
    final isSelected = widget.selectedNav == index;

    return Expanded(
      child: InkWell(
        onTap: () {
          widget.onNavigate(index);
        },

        child: Center(
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 6,
            ),

            decoration: BoxDecoration(
              color: isSelected
                  ? const Color(0xFFD9BBA6)
                  : Colors.transparent,

              borderRadius: BorderRadius.circular(10),
            ),

            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  icon,
                  color: brown,
                  size: 23,
                ),

                const SizedBox(height: 2),

                Text(
                  label,
                  style: TextStyle(
                    color: brown,
                    fontSize: 10,
                    fontWeight: isSelected
                        ? FontWeight.bold
                        : FontWeight.normal,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
