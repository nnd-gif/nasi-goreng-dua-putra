
import 'package:flutter/material.dart';
import 'konfirmasi_pembayaran.dart';

class QrisPage extends StatefulWidget {
  final int total;
  final String catatan;

  const QrisPage({
    super.key,
    required this.total,
    this.catatan = '',
  });

  @override
  State<QrisPage> createState() => _QrisPageState();
}

class _QrisPageState extends State<QrisPage> {
  static const Color cream = Color(0xFFF5E6D0);
  static const Color brown = Color(0xFF653311);
  static const Color orange = Color(0xFFCB7925);

  static const String idPesanan = '#OF2026-002';

  final TextEditingController idTransaksiController =
      TextEditingController();

  bool sedangMemproses = false;

  @override
  void dispose() {
    idTransaksiController.dispose();
    super.dispose();
  }

  String rupiah(int angka) {
    return 'Rp ${angka.toString().replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (m) => '${m[1]}.',
    )}';
  }

  Future<void> konfirmasiPembayaran() async {
    if (idTransaksiController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Silakan masukkan ID Transaksi terlebih dahulu!'),
        ),
      );
      return;
    }

    setState(() {
      sedangMemproses = true;
    });

    await Future.delayed(const Duration(seconds: 2));

    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => KonfirmasiPembayaranPage(
          total: widget.total,
          metode: 'QRIS',
          idPesanan: idPesanan,
          idTransaksi: idTransaksiController.text.trim(),
          catatan: widget.catatan,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cream,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Row(
                children: [
                  IconButton(
                    onPressed: sedangMemproses
                        ? null
                        : () => Navigator.pop(context),
                    icon: const Icon(Icons.arrow_back),
                  ),
                  const Text(
                    'Metode Pembayaran',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 17,
                      color: brown,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 15),

              Container(
                width: double.infinity,
                height: 310,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: const Color(0xFFD8C2A9),
                  ),
                ),
                child: Column(
                  children: [
                    const Text(
                      'QRIS',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: brown,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Expanded(
                      child: Image.asset(
                        'assets/qris.jpg',
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) {
                          return const Center(
                            child: Icon(
                              Icons.broken_image,
                              size: 80,
                              color: Colors.red,
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 5),
                    const Text(
                      'SCAN QRIS UNTUK SEMUA PEMBAYARAN',
                      style: TextStyle(
                        fontSize: 9,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 12),

              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'ID Pesanan',
                  style: TextStyle(
                    fontSize: 12,
                    color: brown,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 5),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: const Color(0xFFD8C2A9),
                  ),
                ),
                child: const Text(
                  idPesanan,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
              ),

              const SizedBox(height: 18),

              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'ID Transaksi',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: brown,
                  ),
                ),
              ),

              const SizedBox(height: 7),

              TextField(
                controller: idTransaksiController,
                enabled: !sedangMemproses,
                decoration: InputDecoration(
                  hintText: 'Masukkan ID Transaksi...',
                  hintStyle: const TextStyle(fontSize: 12),
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 14,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),

              const SizedBox(height: 8),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: const Color(0xFFF4C5B7),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text(
                  'Masukkan ID transaksi yang diperoleh setelah '
                  'melakukan pembayaran.',
                  style: TextStyle(
                    fontSize: 10,
                    color: Color(0xFFB94E4E),
                  ),
                ),
              ),

              const SizedBox(height: 22),

              const Text(
                'Total Harga:',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: brown,
                ),
              ),

              const SizedBox(height: 5),

              Text(
                rupiah(widget.total),
                style: const TextStyle(
                  fontSize: 27,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),

              const SizedBox(height: 25),

              SizedBox(
                width: double.infinity,
                height: 45,
                child: ElevatedButton(
                  onPressed: sedangMemproses
                      ? null
                      : konfirmasiPembayaran,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: orange,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(9),
                    ),
                  ),
                  child: sedangMemproses
                      ? const SizedBox(
                          width: 22,
                          height: 22,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2,
                          ),
                        )
                      : const Text(
                          'Konfirmasi ID Transaksi',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                ),
              ),

              const SizedBox(height: 12),

              const Text(
                'Setelah konfirmasi, silakan tunggu proses pembayaran.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 10,
                  color: brown,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
