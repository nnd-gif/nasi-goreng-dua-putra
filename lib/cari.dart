
import 'package:flutter/material.dart';
import 'pesanan_model.dart';

class CariPage extends StatefulWidget {
  final ValueChanged<MenuProduct> onAdd;
  final ValueChanged<MenuProduct> onOpenDetail;
  final int selectedNav;
  final ValueChanged<int> onNavigate;

  const CariPage({
    super.key,
    required this.onAdd,
    required this.onOpenDetail,
    required this.selectedNav,
    required this.onNavigate,
  });

  @override
  State<CariPage> createState() => _CariPageState();
}

class _CariPageState extends State<CariPage> {
  final TextEditingController searchController =
      TextEditingController();

  String selectedCategory = 'Semua';

  List<String> recentSearches = [
    'nasi goreng',
    'nasi goreng mawut',
  ];

  final List<String> categories = [
    'Semua',
    'Original',
    'Mie',
    'Spesial',
  ];

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  List<MenuProduct> get filteredProducts {
    return nasgorProducts.where((product) {
      final search = searchController.text.toLowerCase();

      final matchName =
          product.name.toLowerCase().contains(search);

      final matchCategory =
          selectedCategory == 'Semua' ||
          product.category == selectedCategory;

      return matchName && matchCategory;
    }).toList();
  }

  void searchMenu(String value) {
    setState(() {});
  }

  void chooseRecentSearch(String value) {
  searchController.text = value;

  setState(() {
    selectedCategory = 'Semua';
  });
}

  void saveSearch() {
    final value = searchController.text.trim();

    if (value.isNotEmpty) {
      setState(() {
        recentSearches.remove(value);
        recentSearches.insert(0, value);

        if (recentSearches.length > 5) {
          recentSearches.removeLast();
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appCream,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(
                  16, 12, 16, 16,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    // JUDUL DAN TOMBOL KEMBALI
                    Row(
                      children: [
                        IconButton(
                          onPressed: () {
                            widget.onNavigate(0);
                          },
                          icon: const Icon(
                            Icons.arrow_back,
                            color: appBrown,
                            size: 25,
                          ),
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(),
                        ),
                        const SizedBox(width: 10),
                        const Text(
                          'Cari',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: appBrown,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 18),

                    // KOLOM PENCARIAN
                    Container(
                      height: 48,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: TextField(
                        controller: searchController,
                        onChanged: searchMenu,
                        onSubmitted: (_) => saveSearch(),
                        decoration: InputDecoration(
                          hintText: 'Cari nasi goreng...',
                          hintStyle: const TextStyle(
                            fontSize: 12,
                            color: Colors.grey,
                          ),
                          prefixIcon: const Icon(
                            Icons.search,
                            size: 20,
                            color: appBrown,
                          ),
                          suffixIcon: IconButton(
                            onPressed: () {
                              searchController.clear();
                              setState(() {});
                            },
                            icon: const Icon(
                              Icons.close,
                              size: 19,
                              color: Colors.grey,
                            ),
                          ),
                          border: InputBorder.none,
                          contentPadding:
                              const EdgeInsets.symmetric(
                            vertical: 13,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 18),

                    // PENCARIAN TERAKHIR
                    const Text(
                      'Pencarian Terakhir',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: appBrown,
                      ),
                    ),

                    const SizedBox(height: 10),

                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: recentSearches.map((search) {
                        return GestureDetector(
                          onTap: () {
                            chooseRecentSearch(search);
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 13,
                              vertical: 9,
                            ),
                            decoration: BoxDecoration(
                              color: appPeach,
                              borderRadius:
                                  BorderRadius.circular(8),
                            ),
                            child: Text(
                              search,
                              style: const TextStyle(
                                fontSize: 10,
                                color: appBrown,
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),

                    const SizedBox(height: 22),

  

                    // KATEGORI
                    const Text(
                      'Kategori',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: appBrown,
                      ),
                    ),

                    const SizedBox(height: 12),

                    Row(
                      mainAxisAlignment:
                          MainAxisAlignment.spaceBetween,
                      children: [
                        categoryItem(
                          'Semua',
                          Icons.grid_view_rounded,
                        ),
                        categoryItem(
                          'Original',
                          Icons.restaurant,
                        ),
                        categoryItem(
                          'Mie',
                          Icons.ramen_dining,
                        ),
                        categoryItem(
                          'Spesial',
                          Icons.star,
                        ),
                      ],
                    ),

                    const SizedBox(height: 22),

                    // HASIL PENCARIAN
                    const Text(
                      'Hasil Pencarian',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: appBrown,
                      ),
                    ),

                    const SizedBox(height: 12),

                    if (filteredProducts.isEmpty)
                      const Center(
                        child: Padding(
                          padding: EdgeInsets.all(30),
                          child: Text(
                            'Menu tidak ditemukan',
                            style: TextStyle(
                              color: appBrown,
                              fontSize: 13,
                            ),
                          ),
                        ),
                      )
                    else
                      ...filteredProducts.map((product) {
                        return menuCard(product);
                      }),
                  ],
                ),
              ),
            ),

            // NAVIGASI BAWAH
            OrderBottomNavigation(
              selectedIndex: widget.selectedNav,
              onTap: widget.onNavigate,
            ),
          ],
        ),
      ),
    );
  }

  // ITEM KATEGORI
  Widget categoryItem(String category, IconData icon) {
    final bool isSelected =
        selectedCategory == category;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedCategory = category;
        });
      },
      child: Column(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(9),
              border: Border.all(
                color: isSelected
                    ? appOrange
                    : Colors.transparent,
                width: 1.5,
              ),
            ),
            child: Icon(
              icon,
              size: 19,
              color: isSelected ? appOrange : appBrown,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            category,
            style: TextStyle(
              fontSize: 9,
              color: isSelected ? appOrange : appBrown,
              fontWeight: isSelected
                  ? FontWeight.bold
                  : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }

  // KARTU MENU
  Widget menuCard(MenuProduct product) {
    return GestureDetector(
      onTap: () {
        widget.onOpenDetail(product);
      },
      child: Container(
        height: 76,
        margin: const EdgeInsets.only(bottom: 7),
        decoration: BoxDecoration(
          color: appCream,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: appPeach,
            width: 1,
          ),
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: productImage(
                product.image,
                width: 68,
                height: 74,
              ),
            ),

            const SizedBox(width: 9),

            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: appBrown,
                    ),
                  ),

                  const SizedBox(height: 5),

                  Text(
                    product.priceLabel,
                    style: const TextStyle(
                      fontSize: 10,
                      color: appOrange,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 4),

                  const Text(
                    'Lihat detail menu',
                    style: TextStyle(
                      fontSize: 8,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),

            IconButton(
              onPressed: () {
                widget.onAdd(product);
              },
              icon: const Icon(
                Icons.add_circle,
                color: appOrange,
                size: 22,
              ),
            ),

            const SizedBox(width: 4),
          ],
        ),
      ),
    );
  }
}

// ==========================================
// HALAMAN DETAIL MENU
// ==========================================

class DetailMenuPage extends StatefulWidget {
  final MenuProduct product;
  final ValueChanged<MenuProduct> onAdd;
  final VoidCallback onBack;

  const DetailMenuPage({
    super.key,
    required this.product,
    required this.onAdd,
    required this.onBack,
  });

  @override
  State<DetailMenuPage> createState() =>
      _DetailMenuPageState();
}

class _DetailMenuPageState extends State<DetailMenuPage> {
  int jumlah = 1;

  @override
  Widget build(BuildContext context) {
    final product = widget.product;

    return Scaffold(
      backgroundColor: appCream,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    // TOMBOL KEMBALI DAN JUDUL
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [
                          IconButton(
                            onPressed: widget.onBack,
                            icon: const Icon(
                              Icons.arrow_back,
                              color: appBrown,
                            ),
                          ),
                          const Text(
                            'Detail Menu',
                            style: TextStyle(
                              fontSize: 19,
                              fontWeight: FontWeight.bold,
                              color: appBrown,
                            ),
                          ),
                        ],
                      ),
                    ),

                    // FOTO MENU
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: SizedBox(
                          width: double.infinity,
                          height: 230,
                          child: productImage(
                            product.image,
                            width: double.infinity,
                            height: 230,
                          ),
                        ),
                      ),
                    ),

                    // INFORMASI MENU
                    Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,
                        children: [
                          Text(
                            product.name,
                            style: const TextStyle(
                              fontSize: 21,
                              fontWeight: FontWeight.bold,
                              color: appBrown,
                            ),
                          ),

                          const SizedBox(height: 8),

                          Text(
                            product.priceLabel,
                            style: const TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                              color: appOrange,
                            ),
                          ),

                          const SizedBox(height: 18),

                          const Text(
                            'Kategori',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: appBrown,
                            ),
                          ),

                          const SizedBox(height: 5),

                          Text(
                            product.category,
                            style: const TextStyle(
                              fontSize: 13,
                              color: appBrown,
                            ),
                          ),

                          const SizedBox(height: 25),

                          const Text(
                            'Jumlah Pesanan',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: appBrown,
                            ),
                          ),

                          const SizedBox(height: 12),

                          Row(
                            children: [
                              quantityButton(
                                Icons.remove,
                                () {
                                  if (jumlah > 1) {
                                    setState(() {
                                      jumlah--;
                                    });
                                  }
                                },
                              ),

                              Padding(
                                padding:
                                    const EdgeInsets.symmetric(
                                  horizontal: 22,
                                ),
                                child: Text(
                                  '$jumlah',
                                  style: const TextStyle(
                                    fontSize: 17,
                                    fontWeight: FontWeight.bold,
                                    color: appBrown,
                                  ),
                                ),
                              ),

                              quantityButton(
                                Icons.add,
                                () {
                                  setState(() {
                                    jumlah++;
                                  });
                                },
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // TOMBOL TAMBAH KE KERANJANG
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: const BoxDecoration(
                color: Colors.white,
                border: Border(
                  top: BorderSide(color: appPeach),
                ),
              ),
              child: SizedBox(
                height: 48,
                child: ElevatedButton(
                  onPressed: () {
                    for (int i = 0; i < jumlah; i++) {
                      widget.onAdd(product);
                    }

                    widget.onBack();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: appBrown,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Tambah ke Keranjang',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // TOMBOL JUMLAH
  Widget quantityButton(
    IconData icon,
    VoidCallback onPressed,
  ) {
    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        width: 35,
        height: 35,
        decoration: BoxDecoration(
          color: appPeach,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(
          icon,
          color: appBrown,
          size: 19,
        ),
      ),
    );
  }
}
