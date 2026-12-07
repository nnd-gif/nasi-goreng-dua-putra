
import 'package:flutter/material.dart';
import 'pesanan_model.dart';

class BerandaPage extends StatefulWidget {
  final ValueChanged<MenuProduct> onAdd;
  final ValueChanged<MenuProduct> onOpenDetail;
  final VoidCallback onSearch;
  final VoidCallback onNotification;
  final int selectedNav;
  final ValueChanged<int> onNavigate;

  const BerandaPage({
    super.key,
    required this.onAdd,
    required this.onOpenDetail,
    required this.onSearch,
    required this.onNotification,
    this.selectedNav = 0,
    required this.onNavigate,
  });

  @override
  State<BerandaPage> createState() => _BerandaPageState();
}

class _BerandaPageState extends State<BerandaPage> {
  String selectedCategory = 'Semua';

  @override
  Widget build(BuildContext context) {
    final filteredProducts = selectedCategory == 'Semua'
        ? nasgorProducts
        : nasgorProducts
            .where((product) =>
                product.category == selectedCategory)
            .toList();

    return Scaffold(
      backgroundColor: appCream,

      bottomNavigationBar: OrderBottomNavigation(
        selectedIndex: widget.selectedNav,
        onTap: widget.onNavigate,
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 15, 16, 20),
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
                        style: TextStyle(
                          fontSize: 10,
                          color: Colors.black54,
                        ),
                      ),
                    ],
                  ),

                  IconButton(
                    onPressed: widget.onNotification,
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

              const SizedBox(height: 20),

              // JUDUL MENU
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    selectedCategory == 'Semua'
                        ? 'Menu Populer'
                        : 'Menu $selectedCategory',
                    style: const TextStyle(
                      color: appBrown,
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  InkWell(
                    onTap: widget.onSearch,
                    child: const Row(
                      children: [
                        Text(
                          'Lihat Semua',
                          style: TextStyle(
                            color: appBrown,
                            fontSize: 11,
                          ),
                        ),
                        Icon(
                          Icons.chevron_right,
                          color: appBrown,
                          size: 18,
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // DAFTAR MENU SESUAI KATEGORI
              if (filteredProducts.isEmpty)
                const Center(
                  child: Padding(
                    padding: EdgeInsets.all(25),
                    child: Text('Belum ada menu pada kategori ini.'),
                  ),
                )
              else
                menuGrid(filteredProducts),
            ],
          ),
        ),
      ),
    );
  }

  // SEARCH BAR
  Widget searchBar() {
    return InkWell(
      onTap: widget.onSearch,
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
              style: TextStyle(
                fontSize: 13,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // BANNER
  Widget banner() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: SizedBox(
        width: double.infinity,
        height: 145,
        child: Stack(
          children: [
            Positioned.fill(
              child: Image.asset(
                'assets/banner.jpeg',
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(color: appBrown);
                },
              ),
            ),

            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                    colors: [
                      Colors.black.withValues(alpha: 0.60),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),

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
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 9,
                    ),
                  ),
                ],
              ),
            ),

            Positioned(
              left: 10,
              bottom: 10,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 4,
                ),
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

  // KATEGORI
  Widget categorySection() {
    final names = [
      'Semua',
      'Original',
      'Mie',
      'Spesial',
    ];

    final icons = [
      Icons.qr_code_scanner,
      Icons.soup_kitchen,
      Icons.tapas,
      Icons.star,
    ];

    return Row(
      children: List.generate(names.length, (i) {
        final isSelected = selectedCategory == names[i];

        return Expanded(
          child: InkWell(
            onTap: () {
              setState(() {
                selectedCategory = names[i];
              });
            },
            borderRadius: BorderRadius.circular(10),
            child: Column(
              children: [
                Container(
                  width: 47,
                  height: 46,
                  decoration: BoxDecoration(
                    color: isSelected
                        ? const Color(0xFFEBCFAF)
                        : Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: isSelected
                        ? Border.all(
                            color: appBrown,
                            width: 1.3,
                          )
                        : null,
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x18000000),
                        blurRadius: 4,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Icon(
                    icons[i],
                    color: appBrown,
                    size: 25,
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  names[i],
                  style: TextStyle(
                    color: appBrown,
                    fontSize: 10,
                    fontWeight: isSelected
                        ? FontWeight.bold
                        : FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }

  // GRID MENU
  Widget menuGrid(List<MenuProduct> products) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: products.length,
      gridDelegate:
          const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.95,
      ),
      itemBuilder: (context, index) {
        final product = products[index];

        return menuCard(product);
      },
    );
  }

  // KARTU MENU
  Widget menuCard(MenuProduct product) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF5E5D1),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: const Color(0xFFD8C2A9),
        ),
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
          // FOTO DAN DETAIL BISA DITEKAN
          Expanded(
            child: InkWell(
              onTap: () {
                widget.onOpenDetail(product);
              },
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(10),
              ),
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(10),
                ),
                child: SizedBox(
                  width: double.infinity,
                  child: productImage(
                    product.image,
                    width: double.infinity,
                    height: double.infinity,
                  ),
                ),
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.fromLTRB(8, 7, 7, 7),
            child: Row(
              children: [
                Expanded(
                  child: InkWell(
                    onTap: () {
                      widget.onOpenDetail(product);
                    },
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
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
                ),

                // TOMBOL TAMBAH
                InkWell(
                  onTap: () {
                    widget.onAdd(product);
                  },
                  child: Container(
                    width: 27,
                    height: 27,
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
    );
  }
}
