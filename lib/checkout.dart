import 'package:aplikasi_saya/metode_pembayaran.dart';
import 'package:flutter/material.dart';

// WARNA APLIKASI
const Color appCream = Color(0xFFF5E6D0);
const Color appBrown = Color(0xFF653311);
const Color appOrange = Color(0xFFCB7925);
const Color appLightBrown = Color(0xFFEBD2B1);

// MODEL PESANAN
class CheckoutItem {
  final String nama;
  final String gambar;
  final int harga;
  final int jumlah;

  CheckoutItem({
    required this.nama,
    required this.gambar,
    required this.harga,
    required this.jumlah,
  });
}

// ================= CHECKOUT =================

class CheckoutPage extends StatefulWidget {
  const CheckoutPage({super.key});

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  final TextEditingController catatanController =
      TextEditingController();

  String metodePembayaran = 'QRIS';

  final List<CheckoutItem> pesanan = [
    CheckoutItem(
      nama: 'Nasi Goreng',
      gambar: 'assets/nasi goreng biasa.png',
      harga: 12000,
      jumlah: 1,
    ),
    CheckoutItem(
      nama: 'Nasi Goreng Mawut',
      gambar: 'assets/mawut.png',
      harga: 12000,
      jumlah: 1,
    ),
  ];

  int get totalHarga {
    int total = 0;

    for (var item in pesanan) {
      total += item.harga * item.jumlah;
    }

    return total;
  }

  String rupiah(int angka) {
    return 'Rp ${angka.toString().replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (match) => '${match[1]}.',
    )}';
  }

  @override
  void dispose() {
    catatanController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appCream,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // TOMBOL KEMBALI
              Row(
                children: [
                  IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: const Icon(Icons.arrow_back),
                  ),
                ],
              ),

              const SizedBox(height: 10),

              const Text(
                'Pesanan Anda',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: appBrown,
                ),
              ),

              const SizedBox(height: 15),

              // DAFTAR PESANAN
              ...pesanan.map((item) {
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF8EBDD),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.asset(
                          item.gambar,
                          width: 80,
                          height: 75,
                          fit: BoxFit.cover,
                        ),
                      ),

                      const SizedBox(width: 12),

                      Expanded(
                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.nama,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                            ),

                            const SizedBox(height: 8),

                            Text(
                              rupiah(item.harga),
                              style: const TextStyle(
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),

                      Text(
                        'x${item.jumlah}',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                );
              }),

              const SizedBox(height: 10),

              // CATATAN
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: appLightBrown,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: TextField(
                  controller: catatanController,
                  decoration: const InputDecoration(
                    hintText: 'Tambah Catatan:',
                    border: InputBorder.none,
                    suffixIcon: Icon(
                      Icons.edit,
                      color: appBrown,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // METODE PEMBAYARAN
              const Text(
                'Pilih Metode Pembayaran',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),

              const SizedBox(height: 10),

              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          MetodePembayaranPage(
                        total: totalHarga,
                      ),
                    ),
                  );
                },
                child: Container(
                  padding: const EdgeInsets.all(13),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF8EBDD),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.qr_code,
                        color: appBrown,
                      ),

                      const SizedBox(width: 10),

                      const Expanded(
                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,
                          children: [
                            Text(
                              'QRIS',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              'Pindai untuk pembayaran',
                              style: TextStyle(fontSize: 10),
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

              const SizedBox(height: 20),

              // RINGKASAN
              Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: appLightBrown,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment:
                          MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Subtotal'),
                        Text(rupiah(totalHarga)),
                      ],
                    ),

                    const SizedBox(height: 8),

                    Row(
                      mainAxisAlignment:
                          MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Total',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          rupiah(totalHarga),
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: appBrown,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 15),

              // TOMBOL LANJUT
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            MetodePembayaranPage(
                          total: totalHarga,
                        ),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: appOrange,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  child: const Text(
                    'Lanjut ke Pembayaran',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),

      // NAVIGASI BAWAH
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color(0xFFEAD0AE),
        selectedItemColor: appBrown,
        unselectedItemColor: appBrown,
        currentIndex: 1,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Beranda',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: 'Keranjang',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Akun',
          ),
        ],
      ),
    );
  }
}
