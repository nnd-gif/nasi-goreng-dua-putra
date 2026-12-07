
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'konfirmasi_pembayaran.dart';

class TransferBcaPage extends StatefulWidget {
  final int total;

  const TransferBcaPage({
    super.key,
    required this.total,
  });

  @override
  State<TransferBcaPage> createState() => _TransferBcaPageState();
}

class _TransferBcaPageState extends State<TransferBcaPage> {
  static const Color cream = Color(0xFFF5E6D0);
  static const Color brown = Color(0xFF653311);
  static const Color orange = Color(0xFFCB7925);

  static const String nomorRekening = '3680072981';
  static const String namaPemilik = 'Eka Wahyu Prasetyo';
  static const String idPesanan = '#OF2026-002';

  @override
  void initState() {
    super.initState();
    prosesSimulasi();
  }

  Future<void> prosesSimulasi() async {
    // Memberi waktu agar pelanggan melihat informasi rekening.
    await Future.delayed(const Duration(seconds: 8));

    if (!mounted) return;

    // Tampilkan loading simulasi.
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => const Center(
        child: CircularProgressIndicator(color: orange),
      ),
    );

    await Future.delayed(const Duration(seconds: 2));

    if (!mounted) return;

    Navigator.pop(context);

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => KonfirmasiPembayaranPage(
          total: widget.total,
          metode: 'Transfer BCA',
          idPesanan: idPesanan,
        ),
      ),
    );
  }

  String rupiah(int angka) {
    return 'Rp ${angka.toString().replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (m) => '${m[1]}.',
    )}';
  }

  Widget kotakSalin(String judul, String isi) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 7),
          child: Text(
            judul,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: brown,
            ),
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 13,
            vertical: 8,
          ),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: brown.withValues(alpha: 0.3)),
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  isi,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
              IconButton(
                onPressed: () {
                  Clipboard.setData(ClipboardData(text: isi));
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Berhasil disalin')),
                  );
                },
                icon: const Icon(Icons.copy, color: brown),
              ),
            ],
          ),
        ),
      ],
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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.arrow_back),
                  ),
                  const Text(
                    'Transfer BCA',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 30),
              kotakSalin('Nomor Rekening', nomorRekening),
              const SizedBox(height: 7),
              Padding(
                padding: const EdgeInsets.only(left: 5),
                child: Text(
                  'a.n $namaPemilik',
                  style: const TextStyle(fontSize: 12),
                ),
              ),
              const SizedBox(height: 22),
              kotakSalin('ID Pesanan', idPesanan),
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFF4D4C8),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.info_outline, color: Colors.red),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Salin ID pesanan dan masukkan ke kolom catatan saat transaksi.',
                        style: TextStyle(
                          color: Colors.red,
                          fontSize: 11,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 55),
              const Center(
                child: Text(
                  'Total Harga:',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 17,
                  ),
                ),
              ),
              const SizedBox(height: 5),
              Center(
                child: Text(
                  rupiah(widget.total),
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 28,
                    color: brown,
                  ),
                ),
              ),
              const SizedBox(height: 35),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: const Color(0xFFEBD2B1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text(
                  'Silakan lakukan transfer sesuai total pembayaran. '
                  'Halaman ini merupakan simulasi pembayaran.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 12),
                ),
              ),
              const SizedBox(height: 15),
              const Center(
                child: Text(
                  'Memproses simulasi pembayaran otomatis...',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: brown,
                    fontSize: 11,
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
