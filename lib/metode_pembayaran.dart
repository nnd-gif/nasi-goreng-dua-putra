
import 'package:flutter/material.dart';
import 'qris.dart';
import 'transfer_bca.dart';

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

  static const Color payCream = Color(0xFFF5E6D0);
  static const Color payBrown = Color(0xFF653311);

  String rupiah(int angka) {
    return 'Rp ${angka.toString().replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (match) => '${match[1]}.',
    )}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: payCream,
      body: SafeArea(
        child: Padding(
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
                    'Metode Pembayaran',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 35),

              // QRIS
              pilihanPembayaran(
                nama: 'QRIS',
                deskripsi: 'Pindai untuk pembayaran',
                icon: Icons.qr_code_2,
              ),

              const SizedBox(height: 15),

              // BCA
              pilihanPembayaran(
                nama: 'Transfer BCA',
                deskripsi: 'Bank / dompet digital',
                icon: Icons.account_balance,
              ),

              const Spacer(),

              Center(
                child: Text(
                  'Total Pembayaran ${rupiah(widget.total)}',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                    color: payBrown,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // TOMBOL PILIH
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    if (pilihan == 'QRIS') {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => QrisPage(
                            total: widget.total,
                          ),
                        ),
                      );
                    } else {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              TransferBcaPage(
                            total: widget.total,
                          ),
                        ),
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: payBrown,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  child: const Text(
                    'Pilih',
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

  // WIDGET PILIHAN METODE
  Widget pilihanPembayaran({
    required String nama,
    required String deskripsi,
    required IconData icon,
  }) {
    bool aktif = pilihan == nama;

    return GestureDetector(
      onTap: () {
        setState(() {
          pilihan = nama;
        });
      },
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: aktif
              ? const Color(0xFFF8EBDD)
              : Colors.white,
          border: Border.all(
            color: aktif ? payBrown : Colors.transparent,
            width: 1.5,
          ),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Row(
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: payCream,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                icon,
                size: 35,
                color: payBrown,
              ),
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
                    ),
                  ),
                  Text(
                    deskripsi,
                    style: const TextStyle(fontSize: 11),
                  ),
                ],
              ),
            ),

            Radio<String>(
              value: nama,
              groupValue: pilihan,
              activeColor: payBrown,
              onChanged: (value) {
                setState(() {
                  pilihan = value!;
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}
