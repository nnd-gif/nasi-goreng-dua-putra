
import 'package:flutter/material.dart';

const Color appCream = Color(0xFFF8E8D2);
const Color appOrange = Color(0xFFC97924);
const Color appBrown = Color(0xFF653514);

class LupaSandiPage extends StatefulWidget {
  const LupaSandiPage({super.key});

  @override
  State<LupaSandiPage> createState() => _LupaSandiPageState();
}

class _LupaSandiPageState extends State<LupaSandiPage> {
  final emailController = TextEditingController();
  final otpController = TextEditingController();

  bool otpTerkirim = false;

  @override
  void dispose() {
    emailController.dispose();
    otpController.dispose();
    super.dispose();
  }

  void kirimOTP() {
    String email = emailController.text.trim();

    if (!email.endsWith('@gmail.com')) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Masukkan email Gmail yang benar!'),
        ),
      );
      return;
    }

    setState(() {
      otpTerkirim = true;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Kode OTP berhasil dikirim (simulasi).'),
      ),
    );
  }

  void perbaruiSandi() {
    if (emailController.text.trim().isEmpty ||
        otpController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Email dan kode OTP harus diisi!'),
        ),
      );
      return;
    }

    // OTP simulasi untuk testing
    if (otpController.text.trim() != '1234') {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Kode OTP salah!'),
        ),
      );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const BuatSandiPage(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appCream,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              // TOMBOL KEMBALI
              Align(
                alignment: Alignment.centerLeft,
                child: IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(
                    Icons.arrow_back,
                    color: appBrown,
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // ICON EMAIL
              CircleAvatar(
                radius: 48,
                backgroundColor: appOrange,
                child: const Icon(
                  Icons.mail_outline,
                  size: 48,
                  color: Colors.white,
                ),
              ),

              const SizedBox(height: 30),

              const Text(
                'Lupa Sandi',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: appBrown,
                ),
              ),

              const SizedBox(height: 25),

              // EMAIL
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Masukkan Email',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 8),

              TextField(
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  hintText: 'Email',
                  prefixIcon: const Icon(Icons.email_outlined),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 25),

              // OTP
              // KOTAK OTP
Row(
  mainAxisAlignment: MainAxisAlignment.center,
  children: List.generate(4, (index) {
    return Container(
      width: 55,
      height: 60,
      margin: const EdgeInsets.symmetric(horizontal: 5),
      child: TextField(
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        maxLength: 1,
        decoration: InputDecoration(
          counterText: '',
          filled: true,
          fillColor: const Color(0xFFF7E5CE),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }),
),

const SizedBox(height: 20),

              
              const SizedBox(height: 10),

              // KIRIM OTP
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: kirimOTP,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: appOrange,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text('Kirim Kode OTP'),
                ),
              ),

              const SizedBox(height: 15),

              // PERBARUI SANDI
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: perbaruiSandi,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: appBrown,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text('Perbarui Kata Sandi'),
                ),
              ),

              const SizedBox(height: 15),

              const Text(
                'Pastikan email yang dimasukkan benar.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


// ============================================
// HALAMAN BUAT SANDI BARU
// ============================================

class BuatSandiPage extends StatefulWidget {
  const BuatSandiPage({super.key});

  @override
  State<BuatSandiPage> createState() => _BuatSandiPageState();
}

class _BuatSandiPageState extends State<BuatSandiPage> {
  final sandiController = TextEditingController();
  final konfirmasiController = TextEditingController();

  bool hideSandi = true;
  bool hideKonfirmasi = true;

  @override
  void dispose() {
    sandiController.dispose();
    konfirmasiController.dispose();
    super.dispose();
  }

  void ubahSandi() {
    String sandi = sandiController.text;
    String konfirmasi = konfirmasiController.text;

    if (sandi.isEmpty || konfirmasi.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Semua kolom harus diisi!'),
        ),
      );
      return;
    }

    if (sandi.length < 6) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Sandi minimal 6 karakter!'),
        ),
      );
      return;
    }

    if (sandi != konfirmasi) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Konfirmasi sandi tidak sama!'),
        ),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Sandi berhasil diperbarui (simulasi)!'),
      ),
    );

    // Kembali ke halaman login
    Navigator.popUntil(context, (route) => route.isFirst);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appCream,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              // KEMBALI
              Align(
                alignment: Alignment.centerLeft,
                child: IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(
                    Icons.arrow_back,
                    color: appBrown,
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // ICON GEMBOK
              CircleAvatar(
                radius: 50,
                backgroundColor: appOrange,
                child: const Icon(
                  Icons.lock_outline,
                  size: 55,
                  color: Colors.white,
                ),
              ),

              const SizedBox(height: 25),

              const Text(
                'Buat Sandi Baru',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: appBrown,
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                'Untuk akun kamu',
                style: TextStyle(color: appBrown),
              ),

              const SizedBox(height: 35),

              // SANDI BARU
              TextField(
                controller: sandiController,
                obscureText: hideSandi,
                decoration: InputDecoration(
                  hintText: 'Sandi Baru',
                  prefixIcon: const Icon(Icons.lock_outline),
                  suffixIcon: IconButton(
                    onPressed: () {
                      setState(() {
                        hideSandi = !hideSandi;
                      });
                    },
                    icon: Icon(
                      hideSandi
                          ? Icons.visibility_off
                          : Icons.visibility,
                    ),
                  ),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // KONFIRMASI SANDI
              TextField(
                controller: konfirmasiController,
                obscureText: hideKonfirmasi,
                decoration: InputDecoration(
                  hintText: 'Konfirmasi Sandi',
                  prefixIcon: const Icon(Icons.lock_outline),
                  suffixIcon: IconButton(
                    onPressed: () {
                      setState(() {
                        hideKonfirmasi = !hideKonfirmasi;
                      });
                    },
                    icon: Icon(
                      hideKonfirmasi
                          ? Icons.visibility_off
                          : Icons.visibility,
                    ),
                  ),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // TOMBOL UBAH SANDI
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: ubahSandi,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: appOrange,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Ubah Sandi',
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
