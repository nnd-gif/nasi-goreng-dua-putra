import 'package:flutter/material.dart';

import 'pesanan_model.dart';
import 'metode_pembayaran.dart';
import 'qris.dart';
import 'transfer_bca.dart';

class CheckoutPage extends StatefulWidget {
  final List<CartItem> items;
  final VoidCallback onBack;
  final VoidCallback onContinuePayment;
  final int selectedNav;
  final ValueChanged<int> onNavigate;

  const CheckoutPage({
    super.key,
    required this.items,
    required this.onBack,
    required this.onContinuePayment,
    this.selectedNav = 1,
    required this.onNavigate,
  });

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  final noteController = TextEditingController();

  String payment = 'QRIS';

  int get subtotal {
    return widget.items.fold(
      0,
      (sum, item) => sum + item.product.price * item.quantity,
    );
  }

  Future<void> pilihMetode() async {
    final hasil = await Navigator.push<String>(
      context,
      MaterialPageRoute(
        builder: (context) => MetodePembayaranPage(
          total: subtotal,
        ),
      ),
    );

    if (hasil != null) {
      setState(() {
        payment = hasil;
      });
    }
  }

  void lanjutPembayaran() {
    if (widget.items.isEmpty) return;

    if (payment == 'QRIS') {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => QrisPage(
  total: subtotal,
  catatan: noteController.text.trim(),
),
        ),
      );
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => TransferBcaPage(total: subtotal),
        ),
      );
    }
  }

  @override
  void dispose() {
    noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appCream,
      bottomNavigationBar: OrderBottomNavigation(
        selectedIndex: widget.selectedNav,
        onTap: widget.onNavigate,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(18, 18, 18, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              InkWell(
                onTap: widget.onBack,
                child: const Icon(
                  Icons.arrow_back,
                  size: 25,
                  color: Colors.black,
                ),
              ),

              const SizedBox(height: 20),

              const Text(
                'Pesanan Anda',
                style: TextStyle(
                  color: appBrown,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              ...widget.items.map(orderCard),

              const SizedBox(height: 12),

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: appPeach,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: noteController,
                        decoration: const InputDecoration(
                          isDense: true,
                          border: InputBorder.none,
                          hintText: 'Tambah Catatan: ................',
                          hintStyle: TextStyle(
                            fontSize: 11,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ),
                    const Icon(
                      Icons.edit,
                      size: 17,
                      color: appBrown,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 12),

              const Text(
                'Pilih Metode Pembayaran',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),

              const SizedBox(height: 7),

              InkWell(
                onTap: pilihMetode,
                borderRadius: BorderRadius.circular(10),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 13,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF5E8D8),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        payment == 'QRIS'
                            ? Icons.qr_code_2
                            : Icons.account_balance,
                        color: appBrown,
                        size: 27,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              payment,
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              payment == 'QRIS'
                                  ? 'Pindai untuk pembayaran'
                                  : 'Transfer bank',
                              style: const TextStyle(fontSize: 10),
                            ),
                          ],
                        ),
                      ),
                      const Icon(
                        Icons.chevron_right,
                        color: appBrown,
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 12),

              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: appPeach,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Subtotal',
                          style: TextStyle(fontSize: 12),
                        ),
                        Text(
                          rupiah(subtotal),
                          style: const TextStyle(fontSize: 12),
                        ),
                      ],
                    ),
                    const SizedBox(height: 5),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Total',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          rupiah(subtotal),
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: appBrown,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 12),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: widget.items.isEmpty
                      ? null
                      : lanjutPembayaran,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: appOrange,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(24),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 13),
                  ),
                  child: const Text(
                    'Lanjut ke Pembayaran',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget orderCard(CartItem item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(9),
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
              width: 83,
              height: 63,
            ),
          ),
          const SizedBox(width: 9),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.product.name,
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  item.product.priceLabel,
                  style: const TextStyle(fontSize: 11),
                ),
              ],
            ),
          ),
          Text(
            'x${item.quantity}',
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}