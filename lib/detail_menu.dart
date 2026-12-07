
import 'package:flutter/material.dart';
import 'pesanan_model.dart';

class DetailMenuPage extends StatefulWidget {
  final MenuProduct product;
  final ValueChanged<MenuProduct> onAdd;
  final VoidCallback onBack;
  final ValueChanged<int>? onNavigate;

  const DetailMenuPage({
    super.key,
    required this.product,
    required this.onAdd,
    required this.onBack,
    this.onNavigate,
  });

  @override
  State<DetailMenuPage> createState() => _DetailMenuPageState();
}

class _DetailMenuPageState extends State<DetailMenuPage> {
  int jumlah = 1;

  int get stok {
    switch (widget.product.name) {
      case 'Nasi Goreng':
        return 4;
      case 'Nasi Goreng Mawut':
        return 8;
      case 'Nasi Goreng + Telur':
        return 6;
      case 'Bakmi Goreng':
      case 'Bakmi + Telur':
        return 9;
      default:
        return 5;
    }
  }

  String get deskripsi {
    switch (widget.product.name) {
      case 'Nasi Goreng':
        return 'Nasi goreng gurih dengan bumbu khas yang menggugah selera, cocok untuk mengisi perut saat lapar!';

      case 'Nasi Goreng Mawut':
        return 'Perpaduan nasi goreng dan mi yang lezat dengan bumbu pilihan, bikin kenyang dan puas di setiap suapan!';

      case 'Nasi Goreng + Telur':
        return 'Nasi goreng hangat dengan tambahan telur yang lezat, perpaduan sempurna untuk menu makan yang nikmat dan mengenyangkan!';

      case 'Bakmi Goreng':
        return 'Bakmi lezat dengan bumbu gurih yang meresap, disajikan hangat dan nikmat untuk menemani waktu makanmu!';

      case 'Bakmi + Telur':
        return 'Bakmi goreng dengan tambahan telur yang lezat, cocok untuk menemani waktu makanmu!';

      default:
        return 'Menu lezat dengan bumbu pilihan yang menggugah selera.';
    }
  }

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
                padding: const EdgeInsets.fromLTRB(20, 18, 20, 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // HEADER
                    InkWell(
                      onTap: widget.onBack,
                      child: const Row(
                        children: [
                          Icon(
                            Icons.arrow_back,
                            color: Colors.black,
                            size: 21,
                          ),
                          SizedBox(width: 12),
                          Text(
                            'Detail Menu',
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    // FOTO MENU
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: productImage(
                        product.image,
                        width: double.infinity,
                        height: 190,
                      ),
                    ),

                    const SizedBox(height: 14),

                    // NAMA MENU
                    Text(
                      product.name,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: appOrange,
                      ),
                    ),

                    const SizedBox(height: 8),

                    // DESKRIPSI MENU
                    Text(
                      deskripsi,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.black,
                        height: 1.5,
                      ),
                    ),

                    const SizedBox(height: 28),

                    // STOK
                    Text(
                      'Stok Porsi : $stok',
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: appBrown,
                      ),
                    ),

                    const SizedBox(height: 10),

                    // JUMLAH
                    const Text(
                      'Jumlah',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: appOrange,
                      ),
                    ),

                    const SizedBox(height: 10),

                    Row(
                      children: [
                        jumlahButton(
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
                          padding: const EdgeInsets.symmetric(
                            horizontal: 18,
                          ),
                          child: Text(
                            '$jumlah',
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),

                        jumlahButton(
                          Icons.add,
                          () {
                            if (jumlah < stok) {
                              setState(() {
                                jumlah++;
                              });
                            }
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),

      // HARGA DAN TOMBOL KERANJANG
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.fromLTRB(18, 12, 18, 14),
            color: const Color(0xFFF5E5D1),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Total Harga',
                        style: TextStyle(
                          fontSize: 11,
                          color: appBrown,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        rupiah(product.price * jumlah),
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: appBrown,
                        ),
                      ),
                    ],
                  ),
                ),

                Expanded(
                  child: SizedBox(
                    height: 42,
                    child: ElevatedButton(
                      onPressed: () {
                        for (int i = 0; i < jumlah; i++) {
                          widget.onAdd(product);
                        }

                        widget.onBack();
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: appOrange,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(9),
                        ),
                      ),
                      child: const Text(
                        'Tambah Ke Keranjang',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          OrderBottomNavigation(
            selectedIndex: 0,
            onTap: (index) {
              if (widget.onNavigate != null) {
                widget.onNavigate!(index);
              } else {
                widget.onBack();
              }
            },
          ),
        ],
      ),
    );
  }

  Widget jumlahButton(IconData icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(7),
      child: Container(
        width: 35,
        height: 32,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(7),
          border: Border.all(
            color: const Color(0xFFD8C2A9),
          ),
        ),
        child: Icon(
          icon,
          size: 20,
          color: appBrown,
        ),
      ),
    );
  }
}
