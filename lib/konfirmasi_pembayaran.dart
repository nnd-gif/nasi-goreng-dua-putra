
import 'package:flutter/material.dart';
import 'detail_pesanan.dart';

const Color warnaCream = Color(0xFFF5E6D0);
const Color warnaCoklat = Color(0xFF653311);
const Color warnaOrange = Color(0xFFC87925);
const Color warnaPeach = Color(0xFFE9A08D);

class KonfirmasiPembayaranPage extends StatelessWidget {
  final int total;
  final String metode;
  final String idPesanan;
  final String idTransaksi;
  final String catatan;

  const KonfirmasiPembayaranPage({
    super.key,
    required this.total,
    required this.metode,
    required this.idPesanan,
    this.idTransaksi = '',
    this.catatan = '',
  });

  String get tanggal {
    final now = DateTime.now();
    final hari = now.day.toString().padLeft(2, '0');
    final bulan = now.month.toString().padLeft(2, '0');
    final jam = now.hour.toString().padLeft(2, '0');
    final menit = now.minute.toString().padLeft(2, '0');

    return '$hari/$bulan/${now.year}, $jam.$menit';
  }

  String get totalRupiah {
    return 'Rp ${total.toString().replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (m) => '${m[1]}.',
    )}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: warnaCream,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(22),
          child: Column(
            children: [
              const SizedBox(height: 25),

              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Konfirmasi pembayaran',
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const Spacer(),

              Container(
                width: 115,
                height: 115,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: warnaCoklat),
                ),
                child: const Icon(
                  Icons.check_circle,
                  color: warnaCoklat,
                  size: 75,
                ),
              ),

              const SizedBox(height: 25),

              const Text(
                'Pesanan Anda Berhasil Dibuat!',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: warnaCoklat,
                ),
              ),

              const SizedBox(height: 12),

              const Text(
                'Mohon ditunggu ya, kami sedang\nmenyiapkan pesanan terbaik\nuntuk Anda',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 12,
                  color: warnaCoklat,
                ),
              ),

              const SizedBox(height: 30),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFF0D5B8),
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: warnaCoklat),
                ),
                child: Column(
                  children: [
                    infoBaris('Metode Pembayaran', metode),
                    const SizedBox(height: 12),
                    infoBaris('ID Pesanan', idPesanan),
                    const SizedBox(height: 12),
                    infoBaris('Tanggal', tanggal),
                    const SizedBox(height: 12),

                    if (idTransaksi.isNotEmpty) ...[
                      infoBaris('ID Transaksi', idTransaksi),
                      const SizedBox(height: 12),
                    ],

                    if (catatan.isNotEmpty) ...[
                      infoBaris('Catatan', catatan),
                      const SizedBox(height: 12),
                    ],

                    infoBaris('Total', totalRupiah),
                  ],
                ),
              ),

              const Spacer(),

              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: warnaOrange,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => DetailPesananPage(
                          idPesanan: idPesanan,
                        ),
                      ),
                    );
                  },
                  child: const Text(
                    'Lacak Pesanan',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ),

              const SizedBox(height: 12),

              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: warnaOrange,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onPressed: () {
                    Navigator.popUntil(
                      context,
                      (route) => route.isFirst,
                    );
                  },
                  child: const Text(
                    'Kembali ke Beranda',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget infoBaris(String judul, String isi) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          judul,
          style: const TextStyle(
            fontSize: 12,
            color: warnaCoklat,
          ),
        ),
        const SizedBox(width: 12),
        Flexible(
          child: Text(
            isi,
            textAlign: TextAlign.right,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: warnaCoklat,
            ),
          ),
        ),
      ],
    );
  }
}
