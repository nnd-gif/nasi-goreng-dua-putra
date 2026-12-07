
import 'package:flutter/material.dart';
import 'pesanan_model.dart';

class KeranjangPage extends StatelessWidget {
  final List<CartItem> items;
  final void Function(MenuProduct) onAdd;
  final void Function(MenuProduct) onRemoveOne;
  final void Function(MenuProduct) onDelete;
  final VoidCallback onCheckout;
  final int selectedNav;
  final ValueChanged<int> onNavigate;

  const KeranjangPage({
    super.key,
    required this.items,
    required this.onAdd,
    required this.onRemoveOne,
    required this.onDelete,
    required this.onCheckout,
    this.selectedNav = 1,
    required this.onNavigate,
  });

  int get total {
    return items.fold(
      0,
      (jumlah, item) =>
          jumlah + (item.product.price * item.quantity),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appCream,
      body: SafeArea(
        child: Column(
          children: [
            // HEADER
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 12, 18, 15),
              child: Row(
                children: [
                  const Icon(
                    Icons.arrow_back,
                    color: appBrown,
                    size: 23,
                  ),
                  const SizedBox(width: 14),
                  const Expanded(
                    child: Text(
                      'Keranjang',
                      style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                        color: appBrown,
                      ),
                    ),
                  ),
                  Icon(
                    Icons.shopping_cart_outlined,
                    color: appBrown,
                    size: 23,
                  ),
                ],
              ),
            ),

            // DAFTAR MENU
            Expanded(
              child: items.isEmpty
                  ? const Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.shopping_cart_outlined,
                            size: 65,
                            color: appBrown,
                          ),
                          SizedBox(height: 12),
                          Text(
                            'Keranjang masih kosong',
                            style: TextStyle(
                              fontSize: 14,
                              color: appBrown,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 5),
                          Text(
                            'Yuk, pilih menu favoritmu!',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.black54,
                            ),
                          ),
                        ],
                      ),
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 5,
                      ),
                      itemCount: items.length,
                      separatorBuilder: (context, index) =>
                          const SizedBox(height: 13),
                      itemBuilder: (context, index) {
                        final item = items[index];

                        return Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFF8F0),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(9),
                                child: productImage(
                                  item.product.image,
                                  width: 72,
                                  height: 68,
                                ),
                              ),
                              const SizedBox(width: 12),

                              Expanded(
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      item.product.name,
                                      style: const TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      item.product.priceLabel,
                                      style: const TextStyle(
                                        fontSize: 10,
                                        color: appBrown,
                                      ),
                                    ),
                                    const SizedBox(height: 7),

                                    Row(
                                      children: [
                                        quantityButton(
                                          Icons.remove,
                                          () => onRemoveOne(item.product),
                                        ),
                                        Padding(
                                          padding:
                                              const EdgeInsets.symmetric(
                                            horizontal: 10,
                                          ),
                                          child: Text(
                                            '${item.quantity}',
                                            style: const TextStyle(
                                              fontSize: 12,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                        quantityButton(
                                          Icons.add,
                                          () => onAdd(item.product),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),

                              IconButton(
                                onPressed: () => onDelete(item.product),
                                icon: const Icon(
                                  Icons.delete_outline,
                                  color: appBrown,
                                  size: 21,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
            ),

            // BAGIAN BAWAH
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
              color: appCream,
              child: Column(
                children: [
                  if (items.isNotEmpty) ...[
                    // PERINGATAN
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(11),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF4D6CE),
                        borderRadius: BorderRadius.circular(9),
                        border: Border.all(
                          color: const Color(0xFFE9B2A6),
                        ),
                      ),
                      child: const Row(
                        children: [
                          Icon(
                            Icons.error_outline,
                            color: Colors.red,
                            size: 22,
                          ),
                          SizedBox(width: 9),
                          Expanded(
                            child: Text(
                              'Mohon diperhatikan!\n'
                              'Sistem pemesanan diambil sendiri',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                color: Colors.red,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 15),
                  ],

                  // KOTAK PUTIH TOTAL
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.fromLTRB(
                      18, 16, 18, 16,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment:
                              MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Total',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                            ),
                            Text(
                              rupiah(total),
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 18),
                        SizedBox(
                          width: double.infinity,
                          height: 48,
                          child: ElevatedButton(
                            onPressed:
                                items.isEmpty ? null : onCheckout,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: appOrange,
                              disabledBackgroundColor:
                                  Colors.grey.shade400,
                              foregroundColor: Colors.white,
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius:
                                    BorderRadius.circular(30),
                              ),
                            ),
                            child: const Text(
                              'Konfirmasi Pesanan',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // NAVIGASI BAWAH
            OrderBottomNavigation(
              selectedIndex: selectedNav,
              onTap: onNavigate,
            ),
          ],
        ),
      ),
    );
  }

  // TOMBOL TAMBAH DAN KURANG
  Widget quantityButton(
    IconData icon,
    VoidCallback onTap,
  ) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        width: 22,
        height: 22,
        decoration: const BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
        ),
        child: Icon(
          icon,
          size: 15,
          color: appBrown,
        ),
      ),
    );
  }
}
