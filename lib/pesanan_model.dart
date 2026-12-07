import 'package:flutter/material.dart';

class MenuProduct {
  final String name;
  final String priceLabel;
  final int price;
  final String image;
  final String category;

  const MenuProduct({
    required this.name,
    required this.priceLabel,
    required this.price,
    required this.image,
    required this.category,
  });
}

class CartItem {
  final MenuProduct product;
  int quantity;

  CartItem({
    required this.product,
    this.quantity = 1,
  });
}

const nasgorProducts = <MenuProduct>[
  MenuProduct(
    name: 'Nasi Goreng',
    priceLabel: 'Rp. 12.000',
    price: 12000,
    image: 'assets/nasi goreng biasa.png',
    category: 'Original',
  ),
  MenuProduct(
    name: 'Nasi Goreng Mawut',
    priceLabel: 'Rp. 12.000',
    price: 12000,
    image: 'assets/mawut.png',
    category: 'Mie',
  ),
  MenuProduct(
    name: 'Bakmi Goreng',
    priceLabel: 'Rp. 12.000',
    price: 12000,
    image: 'assets/bakmiegoreng.png',
    category: 'Mie',
  ),
  MenuProduct(
    name: 'Bakmi + Telur',
    priceLabel: 'Rp. 16.000',
    price: 16000,
    image: 'assets/bakmietelur.png',
    category: 'Spesial',
  ),
  MenuProduct(
    name: 'Nasi Goreng + Telur',
    priceLabel: 'Rp. 16.000',
    price: 16000,
    image: 'assets/nasgor telur.png',
    category: 'Spesial',
  ),
];

const Color appCream = Color(0xFFF6E6D1);
const Color appBrown = Color(0xFF713B1B);
const Color appOrange = Color(0xFFC97922);
const Color appPeach = Color(0xFFEBCFAF);

String rupiah(int value) {
  String angka = value.toString();
  String hasil = '';

  for (int i = 0; i < angka.length; i++) {
    if (i > 0 && (angka.length - i) % 3 == 0) {
      hasil += '.';
    }
    hasil += angka[i];
  }

  return 'Rp $hasil';
}

Widget productImage(
  String asset, {
  double? width,
  double? height,
}) {
  return Image.asset(
    asset,
    width: width,
    height: height,
    fit: BoxFit.cover,
    errorBuilder: (context, error, stackTrace) {
      return Container(
        width: width,
        height: height,
        color: appPeach,
        child: const Icon(
          Icons.restaurant,
          color: appBrown,
          size: 35,
        ),
      );
    },
  );
}

class OrderBottomNavigation extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onTap;

  const OrderBottomNavigation({
    super.key,
    required this.selectedIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final labels = ['Beranda', 'Keranjang', 'Akun'];
    final icons = [
      Icons.home,
      Icons.shopping_cart,
      Icons.person,
    ];

    return Container(
      color: const Color(0xFFEBD0B3),
      padding: const EdgeInsets.only(
        top: 5,
        bottom: 7,
      ),
      child: Row(
        children: List.generate(3, (i) {
          return Expanded(
            child: InkWell(
              onTap: () => onTap(i),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 13,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: selectedIndex == i
                          ? const Color(0xFFDDBBA0)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(9),
                    ),
                    child: Icon(
                      icons[i],
                      color: appBrown,
                      size: 25,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    labels[i],
                    style: TextStyle(
                      color: appBrown,
                      fontSize: 10,
                      fontWeight: selectedIndex == i
                          ? FontWeight.bold
                          : FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}