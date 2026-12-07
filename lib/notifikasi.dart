
import 'package:flutter/material.dart';
import 'pesanan_model.dart';
import 'detail_pesanan.dart';

class NotifikasiPage extends StatelessWidget {
  final int selectedNav;
  final ValueChanged<int> onNavigate;
  final VoidCallback onBack;

  const NotifikasiPage({
    super.key,
    required this.selectedNav,
    required this.onNavigate,
    required this.onBack,
  });

  // Membuka halaman Detail Pesanan
  void bukaDetailPesanan(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const DetailPesananPage(
          idPesanan: 'NDP-001',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appCream,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 15,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // HEADER
                    Row(
                      children: [
                        IconButton(
                          onPressed: onBack,
                          icon: const Icon(
                            Icons.arrow_back,
                            color: appBrown,
                            size: 25,
                          ),
                          padding: EdgeInsets.zero,
                        ),
                        const SizedBox(width: 8),
                        const Text(
                          'Notifikasi',
                          style: TextStyle(
                            fontSize: 19,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 22),

                    // NOTIFIKASI 1
                    notificationCard(
                      icon: Icons.notifications_active,
                      title: 'Pesanan telah selesai!',
                      description:
                          'Nasi goreng original anda sudah selesai diproses. Mohon segera ambil di lokasi kami.',
                      iconColor: appBrown,
                      showDot: true,
                    ),

                    const SizedBox(height: 14),

                    // NOTIFIKASI 2 - BISA DIKLIK
                    notificationCard(
                      icon: Icons.timer_outlined,
                      title: 'Pesanan diproses',
                      description: 'Pesanan anda sedang diproses.',
                      iconColor: appBrown,
                      onTap: () {
                        bukaDetailPesanan(context);
                      },
                    ),

                    const SizedBox(height: 14),

                    // NOTIFIKASI 3
                    notificationCard(
                      icon: Icons.check_circle,
                      title: 'Pesanan diterima',
                      description:
                          'Pesanan anda telah diterima oleh dapur.',
                      iconColor: appBrown,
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

  // KARTU NOTIFIKASI
  Widget notificationCard({
    required IconData icon,
    required String title,
    required String description,
    required Color iconColor,
    bool showDot = false,
    VoidCallback? onTap,
  }) {
    return Material(
      color: const Color(0xFFFFF8F0),
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          width: double.infinity,
          constraints: const BoxConstraints(
            minHeight: 96,
          ),
          padding: const EdgeInsets.all(15),
          child: Row(
            children: [
              Container(
                width: 45,
                height: 45,
                decoration: const BoxDecoration(
                  color: appCream,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icon,
                  color: iconColor,
                  size: 27,
                ),
              ),

              const SizedBox(width: 14),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      description,
                      style: const TextStyle(
                        fontSize: 10,
                        color: Colors.black54,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),

              if (showDot)
                Container(
                  width: 9,
                  height: 9,
                  margin: const EdgeInsets.only(
                    left: 5,
                    bottom: 35,
                  ),
                  decoration: const BoxDecoration(
                    color: appBrown,
                    shape: BoxShape.circle,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
