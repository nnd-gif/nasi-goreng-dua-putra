
import 'package:flutter/material.dart';
import 'transfer_bca.dart';
import 'qris.dart';

class MetodePembayaranPage extends StatefulWidget {
  final int total;

  const MetodePembayaranPage({
    super.key,
    required this.total,
  });

  @override
  State<MetodePembayaranPage> createState() =>
      _MetodePembayaranPageState();
}

class _MetodePembayaranPageState
    extends State<MetodePembayaranPage> {
  String pilihan = 'QRIS';

  static const Color cream = Color(0xFFF5E6D0);
  static const Color brown = Color(0xFF653311);

  String rupiah(int angka) {
    return 'Rp ${angka.toString().replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (m) => '${m[1]}.',
    )}';
  }

  void lanjutPembayaran() {
    if (pilihan == 'Transfer BCA') {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => TransferBcaPage(total: widget.total),
        ),
      );
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => QrisPage(total: widget.total),
        ),
      );
    }
  }

  Widget pilihanPembayaran({
    required String nama,
    required String deskripsi,
    required IconData icon,
  }) {
    final aktif = pilihan == nama;

    return GestureDetector(
      onTap: () {
        setState(() {
          pilihan = nama;
        });
      },
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: aktif ? const Color(0xFFF8EBDD) : Colors.white,
          border: Border.all(
            color: aktif ? brown : Colors.transparent,
            width: 1.5,
          ),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Row(
          children: [
            Container(
              width: 55,
              height: 55,
              decoration: BoxDecoration(
                color: cream,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, size: 32, color: brown),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    nama,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: brown,
                    ),
                  ),
                  Text(
                    deskripsi,
                    style: const TextStyle(fontSize: 12),
                  ),
                ],
              ),
            ),
            Radio<String>(
              value: nama,
              // ignore: deprecated_member_use
              groupValue: pilihan,
              activeColor: brown,
              // ignore: deprecated_member_use
              onChanged: (value) {
                if (value != null) {
                  setState(() => pilihan = value);
                }
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cream,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.arrow_back, color: brown),
                  ),
                  const Text(
                    'Metode Pembayaran',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: brown,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 30),
              const Text(
                'Pilih Metode Pembayaran',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: brown,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 18),
              pilihanPembayaran(
                nama: 'QRIS',
                deskripsi: 'Pindai kode QR untuk pembayaran',
                icon: Icons.qr_code_2,
              ),
              const SizedBox(height: 15),
              pilihanPembayaran(
                nama: 'Transfer BCA',
                deskripsi: 'Bank / dompet digital',
                icon: Icons.account_balance,
              ),
              const Spacer(),
              Center(
                child: Column(
                  children: [
                    const Text(
                      'Total Pembayaran',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: brown,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      rupiah(widget.total),
                      style: const TextStyle(
                        fontSize: 23,
                        fontWeight: FontWeight.bold,
                        color: brown,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: lanjutPembayaran,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: brown,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  child: const Text(
                    'Pilih',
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
}
