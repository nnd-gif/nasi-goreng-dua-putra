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
      (sum, item) =>
          sum + item.product.price * item.quantity,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appCream,

      bottomNavigationBar: OrderBottomNavigation(
        selectedIndex: selectedNav,
        onTap: onNavigate,
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
            18, 18, 18, 20,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // HEADER
              Row(
                children: [
                  const Icon(
                    Icons.arrow_back,
                    color: Colors.black,
                    size: 25,
                  ),

                  const SizedBox(width: 12),

                  const Text(
                    'Keranjang',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),

                  const Spacer(),

                  IconButton(
                    onPressed: () {
                      for (final item
                          in List<CartItem>.from(items)) {
                        onDelete(item.product);
                      }
                    },
                    icon: const Icon(
                      Icons.delete_outline,
                      color: Colors.black,
                      size: 24,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 14),

              // KERANJANG KOSONG
              if (items.isEmpty)
                const Padding(
                  padding: EdgeInsets.symmetric(
                    vertical: 50,
                  ),
                  child: Center(
                    child: Text(
                      'Keranjang masih kosong',
                    ),
                  ),
                ),

              // DAFTAR PRODUK
              ...items.map(cartCard),

              const SizedBox(height: 20),

              // PERINGATAN
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFF2D7D0),
                  border: Border.all(
                    color: const Color(0xFFEBAAA0),
                  ),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Row(
                  children: [
                    Icon(
                      Icons.error_outline,
                      color: Colors.red,
                      size: 27,
                    ),

                    SizedBox(width: 8),

                    Expanded(
                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Mohon diperhatikan!',
                            style: TextStyle(
                              color: Colors.red,
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                            ),
                          ),

                          SizedBox(height: 3),

                          Text(
                            'Sistem pemesanan diambil sendiri',
                            style: TextStyle(
                              color: Colors.red,
                              fontSize: 10,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 42),

              // TOTAL
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFF5E8D8),
                  borderRadius: BorderRadius.circular(9),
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
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        Text(
                          rupiah(total),
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 12),

                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: items.isEmpty
                            ? null
                            : onCheckout,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: appOrange,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(25),
                          ),
                        ),
                        child: const Text(
                          'Konfirmasi Pesanan',
                          style: TextStyle(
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
      ),
    );
  }

  // KARTU PRODUK
  Widget cartCard(CartItem item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(7),
      decoration: BoxDecoration(
        color: const Color(0xFFF5E8D8),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: productImage(
              item.product.image,
              width: 82,
              height: 66,
            ),
          ),

          const SizedBox(width: 8),

          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  item.product.name,
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 3),

                Text(
                  item.product.priceLabel,
                  style: const TextStyle(
                    fontSize: 11,
                  ),
                ),

                const SizedBox(height: 6),

                Row(
                  children: [
                    quantityButton(
                      Icons.remove,
                      () => onRemoveOne(item.product),
                    ),

                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 7,
                      ),
                      child: Text(
                        '${item.quantity}',
                        style: const TextStyle(
                          fontSize: 11,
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
              size: 22,
            ),
          ),
        ],
      ),
    );
  }

  Widget quantityButton(
    IconData icon,
    VoidCallback fn,
  ) {
    return InkWell(
      onTap: fn,
      child: Container(
        width: 20,
        height: 20,
        decoration: const BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
        ),
        child: Icon(
          icon,
          size: 14,
          color: Colors.black,
        ),
      ),
    );
  }
}