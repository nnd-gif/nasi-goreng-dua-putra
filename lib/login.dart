
import 'package:flutter/material.dart';
import 'pesanan_model.dart';

class LoginPage extends StatefulWidget {
  final Function(String email, String password) onLogin;
  final VoidCallback onRegister;
  final VoidCallback onForgotPassword;

  const LoginPage({
    super.key,
    required this.onLogin,
    required this.onRegister,
    required this.onForgotPassword,
  });

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController emailController =
      TextEditingController();

  final TextEditingController passwordController =
      TextEditingController();

  bool isPasswordVisible = false;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  // PROSES LOGIN
  void handleLogin() {
    final email = emailController.text.trim().toLowerCase();
    final password = passwordController.text;

    if (email.isEmpty || password.isEmpty) {
      showMessage(
        'Email dan sandi wajib diisi terlebih dahulu!',
        Colors.red,
      );
      return;
    }

    if (email != 'nasgor@gmail.com' ||
        password != 'nasi goreng dua putra') {
      showMessage(
        'Email atau sandi yang kamu masukkan salah!',
        Colors.red,
      );
      return;
    }

    widget.onLogin(email, password);
  }

  // PESAN
  void showMessage(String message, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: color,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appCream,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(
              horizontal: 22,
              vertical: 20,
            ),
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: 400,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [

                  const SizedBox(height: 35),

                  // LOGO GAMBAR
                  Container(
                    width: 110,
                    height: 110,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: appCream,
                    ),
                    child: ClipOval(
                      child: Image.asset(
                        'assets/logo.png',
                        width: 110,
                        height: 110,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return const Icon(
                            Icons.broken_image,
                            size: 50,
                            color: appBrown,
                          );
                        },
                      ),
                    ),
                  ),

                  const SizedBox(height: 15),

                  // NAMA APLIKASI
                  const Text(
                    'Nasi Goreng Dua Putra',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 21,
                      fontWeight: FontWeight.w600,
                      fontStyle: FontStyle.italic,
                      color: appBrown,
                    ),
                  ),

                  const SizedBox(height: 6),

                  const Text(
                    'Lezat. Cepat. Praktis',
                    style: TextStyle(
                      fontSize: 11,
                      color: appBrown,
                    ),
                  ),

                  const SizedBox(height: 45),

                  const Text(
                    'Selamat Datang!',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: Colors.black,
                    ),
                  ),

                  const SizedBox(height: 10),

                  const Text(
                    'Nikmati nasi goreng favoritmu\n'
                    'hanya dalam beberapa klik',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 11,
                      color: appBrown,
                      height: 1.5,
                    ),
                  ),

                  const SizedBox(height: 30),

                  // LABEL EMAIL
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Email',
                      style: TextStyle(
                        fontSize: 11,
                        color: appBrown,
                      ),
                    ),
                  ),

                  const SizedBox(height: 6),

                  // INPUT EMAIL
                  TextField(
                    controller: emailController,
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(
                      hintText: 'Email',
                      hintStyle: const TextStyle(
                        fontSize: 11,
                        color: Colors.grey,
                      ),
                      prefixIcon: const Icon(
                        Icons.account_circle_outlined,
                        size: 20,
                        color: appBrown,
                      ),
                      filled: true,
                      fillColor: Colors.white,
                      contentPadding:
                          const EdgeInsets.symmetric(
                        vertical: 15,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(9),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),

                  const SizedBox(height: 14),

                  // LABEL SANDI
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Sandi',
                      style: TextStyle(
                        fontSize: 11,
                        color: appBrown,
                      ),
                    ),
                  ),

                  const SizedBox(height: 6),

                  // INPUT SANDI
                  TextField(
                    controller: passwordController,
                    obscureText: !isPasswordVisible,
                    decoration: InputDecoration(
                      hintText: 'Sandi',
                      hintStyle: const TextStyle(
                        fontSize: 11,
                        color: Colors.grey,
                      ),
                      prefixIcon: const Icon(
                        Icons.lock_outline,
                        size: 20,
                        color: appBrown,
                      ),
                      suffixIcon: IconButton(
                        onPressed: () {
                          setState(() {
                            isPasswordVisible =
                                !isPasswordVisible;
                          });
                        },
                        icon: Icon(
                          isPasswordVisible
                              ? Icons.visibility
                              : Icons.visibility_off,
                          size: 19,
                          color: appBrown,
                        ),
                      ),
                      filled: true,
                      fillColor: Colors.white,
                      contentPadding:
                          const EdgeInsets.symmetric(
                        vertical: 15,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(9),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    onSubmitted: (_) => handleLogin(),
                  ),

                  const SizedBox(height: 8),

                  // LUPA SANDI
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: widget.onForgotPassword,
                      style: TextButton.styleFrom(
                        padding: EdgeInsets.zero,
                        minimumSize: Size.zero,
                        tapTargetSize:
                            MaterialTapTargetSize.shrinkWrap,
                      ),
                      child: const Text(
                        'Lupa Sandi?',
                        style: TextStyle(
                          fontSize: 10,
                          color: appBrown,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 18),

                  // TOMBOL MASUK
                  SizedBox(
                    width: double.infinity,
                    height: 46,
                    child: ElevatedButton(
                      onPressed: handleLogin,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: appOrange,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(9),
                        ),
                      ),
                      child: const Text(
                        'Masuk',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 10),

                  // TOMBOL DAFTAR
                  SizedBox(
                    width: double.infinity,
                    height: 46,
                    child: OutlinedButton(
                      onPressed: widget.onRegister,
                      style: OutlinedButton.styleFrom(
                        foregroundColor: appBrown,
                        side: const BorderSide(
                          color: appBrown,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(9),
                        ),
                      ),
                      child: const Text(
                        'Daftar',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 35),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
