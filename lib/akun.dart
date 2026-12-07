
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import 'pesanan_model.dart';

class AkunPage extends StatelessWidget {
  final int selectedNav;
  final ValueChanged<int> onNavigate;
  final VoidCallback onLogout;
  final VoidCallback onNotification;

  const AkunPage({
    super.key,
    required this.selectedNav,
    required this.onNavigate,
    required this.onLogout,
    required this.onNotification,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appCream,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // HEADER AKUN
                    Row(
                      mainAxisAlignment:
                          MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Akun',
                          style: TextStyle(
                            fontSize: 21,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),

                        IconButton(
                          onPressed: onNotification,
                          icon: const Icon(
                            Icons.notifications_none,
                            color: Colors.black,
                            size: 25,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 10),

                    // PROFIL PELANGGAN
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFF8F0),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: appBrown,
                          width: 0.7,
                        ),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 65,
                            height: 65,
                            decoration: BoxDecoration(
                              color: appCream,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: appBrown,
                              ),
                            ),
                            child: const Icon(
                              Icons.person,
                              color: appBrown,
                              size: 42,
                            ),
                          ),

                          const SizedBox(width: 12),

                          const Expanded(
                            child: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Putri Hikmatun Ninda Fazika',
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBox(height: 5),
                                Text(
                                  'putrihikmatun@gmail.com',
                                  style: TextStyle(
                                    fontSize: 10,
                                    color: Colors.black54,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 22),

                    // MENU PESANAN SAYA
                    menuAkun(
                      icon: Icons.receipt_long,
                      title: 'Pesanan Saya',
                      subtitle: 'Lihat Riwayat Pesanan Saya',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                PesananSayaPage(
                              selectedNav: selectedNav,
                              onNavigate: onNavigate,
                            ),
                          ),
                        );
                      },
                    ),

                    const SizedBox(height: 13),

                    // MENU ALAMAT AMBIL
                    menuAkun(
                      icon: Icons.location_on,
                      title: 'Alamat Ambil',
                      subtitle: 'Lokasi Alamat Pengambilan',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                AlamatAmbilPage(
                              selectedNav: selectedNav,
                              onNavigate: onNavigate,
                            ),
                          ),
                        );
                      },
                    ),

                    const SizedBox(height: 45),

                    // TOMBOL KELUAR
                    SizedBox(
                      width: double.infinity,
                      height: 45,
                      child: ElevatedButton.icon(
                        onPressed: () {
                          showDialog(
                            context: context,
                            builder: (dialogContext) {
                              return AlertDialog(
                                backgroundColor: appCream,
                                title: const Text(
                                  'Keluar Akun',
                                  style: TextStyle(
                                    color: appBrown,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                content: const Text(
                                  'Apakah kamu yakin ingin keluar?',
                                ),
                                actions: [
                                  TextButton(
                                    onPressed: () {
                                      Navigator.pop(
                                        dialogContext,
                                      );
                                    },
                                    child: const Text(
                                      'Batal',
                                      style: TextStyle(
                                        color: appBrown,
                                      ),
                                    ),
                                  ),

                                  ElevatedButton(
                                    onPressed: () {
                                      Navigator.pop(
                                        dialogContext,
                                      );
                                      onLogout();
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: appOrange,
                                      foregroundColor: Colors.white,
                                    ),
                                    child: const Text('Keluar'),
                                  ),
                                ],
                              );
                            },
                          );
                        },
                        icon: const Icon(
                          Icons.logout,
                          size: 18,
                        ),
                        label: const Text(
                          'Keluar',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: appOrange,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // NAVIGASI BAWAH
            OrderBottomNavigation(
              selectedIndex: selectedNav,
              onTap: onNavigate,
            ),
          ],
        ),
      ),
    );
  }

  // WIDGET MENU AKUN
  Widget menuAkun({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: const Color(0xFFFFF8F0),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Container(
              width: 45,
              height: 45,
              decoration: BoxDecoration(
                color: appCream,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                icon,
                color: appBrown,
                size: 25,
              ),
            ),

            const SizedBox(width: 13),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 10,
                      color: Colors.black54,
                    ),
                  ),
                ],
              ),
            ),

            const Icon(
              Icons.chevron_right,
              color: appBrown,
              size: 25,
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================
// HALAMAN PESANAN SAYA
// ============================================

class PesananSayaPage extends StatelessWidget {
  final int selectedNav;
  final ValueChanged<int> onNavigate;

  const PesananSayaPage({
    super.key,
    required this.selectedNav,
    required this.onNavigate,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appCream,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // HEADER
                    Row(
                      children: [
                        IconButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          icon: const Icon(
                            Icons.arrow_back,
                            color: appBrown,
                          ),
                        ),
                        const Text(
                          'Pesanan saya',
                          style: TextStyle(
                            fontSize: 19,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 15),

                    // PESANAN NASI GORENG
                    kartuPesanan(
                      image: 'assets/nasi goreng biasa.png',
                      nama: 'Nasi Goreng',
                      harga: 'Rp 12.000',
                      tanggal: '9 oktober 2026, 10:45',
                      status: 'Selesai',
                      warnaStatus: const Color(0xFFB99A91),
                    ),

                    const SizedBox(height: 15),

                    // PESANAN NASI GORENG MAWUT
                    kartuPesanan(
                      image: 'assets/mawut.png',
                      nama: 'Nasi Goreng Mawut',
                      harga: 'Rp 12.000',
                      tanggal: '9 oktober 2026, 11:12',
                      status: 'Diproses',
                      warnaStatus: const Color(0xFFF4C4A5),
                    ),
                  ],
                ),
              ),
            ),

            OrderBottomNavigation(
              selectedIndex: selectedNav,
              onTap: onNavigate,
            ),
          ],
        ),
      ),
    );
  }

  Widget kartuPesanan({
    required String image,
    required String nama,
    required String harga,
    required String tanggal,
    required String status,
    required Color warnaStatus,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF8F0),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(9),
            child: productImage(
              image,
              width: 90,
              height: 75,
            ),
          ),

          const SizedBox(width: 10),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  nama,
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  harga,
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  tanggal,
                  style: const TextStyle(
                    fontSize: 9,
                    color: Colors.black54,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 5),

          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 9,
              vertical: 5,
            ),
            decoration: BoxDecoration(
              color: warnaStatus,
              borderRadius: BorderRadius.circular(15),
            ),
            child: Text(
              status,
              style: const TextStyle(
                fontSize: 9,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================
// HALAMAN ALAMAT AMBIL
// ============================================

class AlamatAmbilPage extends StatelessWidget {
  final int selectedNav;
  final ValueChanged<int> onNavigate;

  const AlamatAmbilPage({
    super.key,
    required this.selectedNav,
    required this.onNavigate,
  });

  // MEMBUKA GOOGLE MAPS
  Future<void> bukaMaps(BuildContext context) async {
    final Uri mapsUrl = Uri.parse(
      'https://maps.app.goo.gl/NGgYK2KZ8FpZ6mRJ7?g_st=ac',
    );

    try {
      final berhasil = await launchUrl(
        mapsUrl,
        mode: LaunchMode.externalApplication,
      );

      if (!berhasil && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Google Maps tidak dapat dibuka.',
            ),
          ),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Terjadi kesalahan saat membuka Maps.',
            ),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appCream,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // HEADER
                    Row(
                      children: [
                        IconButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          icon: const Icon(
                            Icons.arrow_back,
                            color: appBrown,
                          ),
                        ),
                        const Text(
                          'Alamat Ambil',
                          style: TextStyle(
                            fontSize: 19,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 25),

                    // JUDUL ALAMAT
                    const Row(
                      children: [
                        Icon(
                          Icons.home,
                          color: appBrown,
                          size: 35,
                        ),
                        SizedBox(width: 10),
                        Text(
                          'Alamat Pengambilan',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 18),

                    // KARTU ALAMAT YANG BISA DIKLIK
                    InkWell(
                      onTap: () => bukaMaps(context),
                      borderRadius: BorderRadius.circular(12),
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(15),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFF8F0),
                          border: Border.all(
                            color: appBrown,
                            width: 0.7,
                          ),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Row(
                          children: [
                            Icon(
                              Icons.location_on,
                              color: appBrown,
                              size: 25,
                            ),
                            SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                'Jl. Sempol, Ardimulyo, '
                                'Singosari, Kab. Malang, '
                                'Jawa Timur 65153',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  height: 1.5,
                                ),
                              ),
                            ),
                            Icon(
                              Icons.open_in_new,
                              color: appBrown,
                              size: 18,
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 25),

                    // IKON PETA
                    Center(
                      child: InkWell(
                        onTap: () => bukaMaps(context),
                        child: const Icon(
                          Icons.map_outlined,
                          color: appOrange,
                          size: 120,
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    // TOMBOL BUKA MAPS
                    SizedBox(
                      width: double.infinity,
                      height: 45,
                      child: ElevatedButton.icon(
                        onPressed: () => bukaMaps(context),
                        icon: const Icon(
                          Icons.map,
                          size: 19,
                        ),
                        label: const Text(
                          'Buka Google Maps',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: appOrange,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    // PERINGATAN
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(13),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF7D5C6),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Row(
                        children: [
                          Icon(
                            Icons.error_outline,
                            color: Colors.red,
                            size: 28,
                          ),
                          SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              'Pastikan kamu datang sesuai '
                              'alamat di atas ya!',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.red,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            OrderBottomNavigation(
              selectedIndex: selectedNav,
              onTap: onNavigate,
            ),
          ],
        ),
      ),
    );
  }
}
