
import 'package:flutter/material.dart';

const Color selesaiCream = Color(0xFFF5E6D0);
const Color selesaiBrown = Color(0xFF653311);
const Color selesaiOrange = Color(0xFFC87925);

class PesananSelesaiPage extends StatelessWidget {
  final String idPesanan;

  const PesananSelesaiPage({
    super.key,
    required this.idPesanan,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: selesaiCream,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(22),
          child: Column(
            children: [
              const Row(
                children: [
                  Icon(Icons.arrow_back, color: Colors.black),
                  SizedBox(width: 12),
                  Text(
                    'Konfirmasi pembayaran',
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),

              const Spacer(),

              Container(
                width: 115,
                height: 115,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: selesaiBrown),
                ),
                child: const Icon(
                  Icons.check_circle,
                  color: selesaiBrown,
                  size: 75,
                ),
              ),

              const SizedBox(height: 45),

              const Text(
                'Pesanan Selesai',
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                  color: selesaiBrown,
                ),
              ),

              const Spacer(),

              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: selesaiOrange,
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
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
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
}
