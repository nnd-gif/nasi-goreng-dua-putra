
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class TransferBcaPage extends StatelessWidget {
  final int total;

  const TransferBcaPage({
    super.key,
    required this.total,
  });

  static const Color bcaCream = Color(0xFFF5E6D0);
  static const Color bcaBrown = Color(0xFF653311);
  static const Color bcaOrange = Color(0xFFCB7925);
  static const Color bcaLightBrown = Color(0xFFEBD2B1);

  // DATA REKENING
  static const String nomorRekening = '3680072981';
  static const String namaPemilik = 'Eka Wahyu Prasetyo';
  static const String idPesanan = '#OF2026-002';

  String rupiah(int angka) {
    return 'Rp ${angka.toString().replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (match) => '${match[1]}.',
    )}';
  }

  // FUNGSI SALIN
  void salin(BuildContext context, String teks) {
    Clipboard.setData(ClipboardData(text: teks));

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Berhasil disalin'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bcaCream,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // HEADER
              Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.arrow_back),
                  ),
                  const Text(
                    'Transfer BCA',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              // NOMOR REKENING
              const Text(
                'Nomor Rekening',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: bcaBrown),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    const Expanded(
                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,
                        children: [
                          Text(
                            nomorRekening,
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            'a.n $namaPemilik',
                            style: TextStyle(fontSize: 11),
                          ),
                        ],
                      ),
                    ),

                    IconButton(
                      icon: const Icon(
                        Icons.copy,
                        color: bcaBrown,
                      ),
                      onPressed: () {
                        salin(context, nomorRekening);
                      },
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // ID PESANAN
              const Text(
                'ID Pesanan',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    const Expanded(
                      child: Text(
                        idPesanan,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    IconButton(
                      icon: const Icon(
                        Icons.copy,
                        color: bcaBrown,
                      ),
                      onPressed: () {
                        salin(context, idPesanan);
                      },
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 10),

              // PERINGATAN
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFF4D4C8),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Row(
                  children: [
                    Icon(
                      Icons.info_outline,
                      color: Colors.red,
                    ),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Salin ID pesanan dan masukkan ke '
                        'kolom catatan saat transaksi.',
                        style: TextStyle(
                          color: Colors.red,
                          fontSize: 10,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              // TOTAL
              Center(
                child: Column(
                  children: [
                    const Text(
                      'Total Harga:',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 5),

                    Text(
                      rupiah(total),
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 28,
                        color: bcaBrown,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              // INFORMASI
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: bcaLightBrown,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text(
                  'Setelah melakukan transfer, simpan '
                  'bukti pembayaran dan tunjukkan '
                  'kepada kasir.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 12,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // BUTTON TRANSFER
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        backgroundColor: bcaCream,
                        title: const Text(
                          'Konfirmasi Pembayaran',
                        ),
                        content: const Text(
                          'Pastikan kamu sudah melakukan '
                          'transfer sebelum melanjutkan.',
                        ),
                        actions: [
                          TextButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            child: const Text(
                              'Belum',
                              style: TextStyle(
                                color: bcaBrown,
                              ),
                            ),
                          ),

                          ElevatedButton(
                            onPressed: () {
                              Navigator.pop(context);

                              ScaffoldMessenger.of(context)
                                  .showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    'Konfirmasi pembayaran '
                                    'berhasil dikirim.',
                                  ),
                                ),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: bcaOrange,
                            ),
                            child: const Text(
                              'Sudah Transfer',
                              style: TextStyle(
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: bcaOrange,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  child: const Text(
                    'Saya Sudah Transfer',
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
