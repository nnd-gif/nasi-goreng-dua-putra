
import 'package:flutter/material.dart';

class QrisPage extends StatelessWidget {
  final int total;

  const QrisPage({
    super.key,
    required this.total,
  });

  static const Color qrisCream = Color(0xFFF5E6D0);
  static const Color qrisBrown = Color(0xFF653311);
  static const Color qrisOrange = Color(0xFFCB7925);

  String rupiah(int angka) {
    return 'Rp ${angka.toString().replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (match) => '${match[1]}.',
    )}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: qrisCream,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              // HEADER
              Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.arrow_back),
                  ),
                  const Text(
                    'Metode Pembayaran',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 25),

              // KARTU QRIS
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(
                    color: const Color(0xFFD7C5AF),
                  ),
                ),
                child: Column(
                  children: [
                    // LOGO
                    const Row(
                      mainAxisAlignment:
                          MainAxisAlignment.center,
                      children: [
                        Text(
                          'QRIS',
                          style: TextStyle(
                            fontSize: 25,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        SizedBox(width: 5),
                        Icon(
                          Icons.qr_code,
                          color: qrisBrown,
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    const Text(
                      'NASGOR 2 PUTRA QR',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 11,
                      ),
                    ),

                    const Text(
                      'NMID : ID10254450534743',
                      style: TextStyle(fontSize: 9),
                    ),

                    const SizedBox(height: 10),

                    // GAMBAR QR
                    Container(
                      width: 220,
                      height: 220,
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(
                          color: Colors.black12,
                        ),
                      ),
                      child: const Icon(
                        Icons.qr_code_2,
                        size: 195,
                        color: Colors.black,
                      ),
                    ),

                    const SizedBox(height: 15),

                    Text(
                      'Total: ${rupiah(total)}',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 10),

                    const Text(
                      'SATU QR UNTUK SEMUA PEMBAYARAN',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 10,
                      ),
                    ),

                    const Text(
                      'Cek aplikasi penyelenggara pembayaran '
                      'yang mendukung QRIS.',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 9),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 15),

              // INFORMASI
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: qrisOrange,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: const Text(
                  'Setelah pembayaran harap tunggu '
                  'untuk mengambil pesanan secara langsung.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // TOMBOL
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        backgroundColor: qrisCream,
                        title: const Text(
                          'Pembayaran',
                        ),
                        content: const Text(
                          'Silakan lakukan pembayaran '
                          'menggunakan QRIS. Setelah itu, '
                          'konfirmasi kepada kasir.',
                        ),
                        actions: [
                          TextButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            child: const Text(
                              'OK',
                              style: TextStyle(
                                color: qrisBrown,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: qrisOrange,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  child: const Text(
                    'Saya Sudah Membayar',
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
    );
  }
}
