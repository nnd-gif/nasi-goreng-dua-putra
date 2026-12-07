
import 'dart:async';
import 'package:flutter/material.dart';
import 'pesanan_selesai.dart';

const Color detailCream = Color(0xFFF5E6D0);
const Color detailBrown = Color(0xFF653311);
const Color detailOrange = Color(0xFFC87925);
const Color detailPeach = Color(0xFFF0D5B8);

class DetailPesananPage extends StatefulWidget {
  final String idPesanan;

  const DetailPesananPage({
    super.key,
    required this.idPesanan,
  });

  @override
  State<DetailPesananPage> createState() =>
      _DetailPesananPageState();
}

class _DetailPesananPageState extends State<DetailPesananPage> {
  int statusSekarang = 0;
  Timer? timer;

  final List<String> daftarStatus = [
    'Pesanan dikonfirmasi warung',
    'Sedang disiapkan',
    'Siap diambil diwarung',
    'Pesanan sudah diambil',
  ];

  final List<String> daftarWaktu = [
    '10.34',
    '10.40',
    '10.45',
    '10.50',
  ];

  @override
  void initState() {
    super.initState();
    mulaiPembaruanOtomatis();
  }

  void mulaiPembaruanOtomatis() {
    timer = Timer.periodic(
      const Duration(seconds: 5),
      (Timer t) {
        if (!mounted) return;

        if (statusSekarang < daftarStatus.length - 1) {
          setState(() {
            statusSekarang++;
          });
        } else {
          timer?.cancel();

          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (_) => PesananSelesaiPage(
                idPesanan: widget.idPesanan,
              ),
            ),
          );
        }
      },
    );
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: detailCream,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              InkWell(
                onTap: () => Navigator.pop(context),
                child: const Row(
                  children: [
                    Icon(Icons.arrow_back, color: Colors.black),
                    SizedBox(width: 12),
                    Text(
                      'Detail Pesanan',
                      style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 28),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 22),
                decoration: BoxDecoration(
                  color: detailPeach,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: detailBrown),
                ),
                child: Column(
                  children: [
                    Text(
                      statusSekarang >= 2 ? 'Siap Diambil' : '15 Menit',
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    Text(
                      statusSekarang >= 2
                          ? 'Silakan ambil pesanan di warung'
                          : 'lagi disiapkan',
                      style: const TextStyle(
                        fontSize: 12,
                        color: detailBrown,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 14),

              const Text(
                'Ambil sendiri',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey,
                ),
              ),

              const SizedBox(height: 12),

              const Text(
                'Status pesanan',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),

              const SizedBox(height: 18),

              Expanded(
                child: ListView.builder(
                  itemCount: daftarStatus.length,
                  itemBuilder: (context, index) {
                    final selesai = index <= statusSekarang;

                    return IntrinsicHeight(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            width: 22,
                            child: Column(
                              children: [
                                Container(
                                  width: 15,
                                  height: 15,
                                  decoration: BoxDecoration(
                                    color: selesai
                                        ? detailBrown
                                        : Colors.grey.shade400,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                if (index != daftarStatus.length - 1)
                                  Expanded(
                                    child: Container(
                                      width: 2,
                                      color: index < statusSekarang
                                          ? detailBrown
                                          : Colors.grey.shade400,
                                    ),
                                  ),
                              ],
                            ),
                          ),

                          const SizedBox(width: 8),

                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.only(
                                bottom: 25,
                              ),
                              child: Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    daftarStatus[index],
                                    style: const TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black,
                                    ),
                                  ),
                                  Text(
                                    selesai
                                        ? daftarWaktu[index]
                                        : 'Menunggu',
                                    style: const TextStyle(
                                      fontSize: 11,
                                      color: Colors.black,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFF4C5B7),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Disarankan mengambil pesanan kurang dari 30 menit agar tetap menikmati pesanan dalam kondisi terbaik.',
                        style: TextStyle(
                          fontSize: 11,
                          color: Color(0xFFB94E4E),
                        ),
                      ),
                    ),
                    SizedBox(width: 8),
                    Icon(
                      Icons.error_outline,
                      color: Colors.red,
                      size: 28,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
}
