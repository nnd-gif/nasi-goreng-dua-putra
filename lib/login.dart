import 'package:flutter/material.dart';
import 'pesanan_model.dart';

class LoginPage extends StatefulWidget {
  final  Function(String email, String password) onLogin;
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
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool hidePassword = true;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appCream,

      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(
              horizontal: 25,
              vertical: 20,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // LOGO
                Image.asset(
                  'assets/logo.jpeg',
                  height: 150,
                  width: 180,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) {
                    return const Icon(
                      Icons.restaurant,
                      size: 100,
                      color: appBrown,
                    );
                  },
                ),

                const SizedBox(height: 8),

                // NAMA TOKO
                const Text(
                  'Nasi Goreng Dua Putra',
                  style: TextStyle(
                    fontSize: 22,
                    fontStyle: FontStyle.italic,
                    fontFamily: 'serif',
                    color: appBrown,
                  ),
                ),

                const SizedBox(height: 5),

                const Text(
                  'Lezat. Cepat. Praktis',
                  style: TextStyle(
                    fontSize: 12,
                    color: appBrown,
                  ),
                ),

                const SizedBox(height: 25),

                const Text(
                  'Selamat Datang!',
                  style: TextStyle(
                    fontSize: 20,
                    color: Colors.black,
                    fontFamily: 'serif',
                  ),
                ),

                const SizedBox(height: 8),

                const Text(
                  'Nikmati nasi goreng favoritmu\n'
                  'hanya dalam beberapa klik',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 12,
                    color: appBrown,
                  ),
                ),

                const SizedBox(height: 28),

                // EMAIL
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

                const SizedBox(height: 5),

                emailField(),

                const SizedBox(height: 12),

                // PASSWORD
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

                const SizedBox(height: 5),

                passwordField(),

                // LUPA PASSWORD
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: widget.onForgotPassword,
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.zero,
                      minimumSize: const Size(0, 30),
                    ),
                    child: const Text(
                      'Lupa Sandi?',
                      style: TextStyle(
                        fontSize: 10,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 8),

                // BUTTON MASUK
                SizedBox(
                  width: double.infinity,
                  height: 43,
                  child: ElevatedButton(
                    onPressed: () {
                      widget.onLogin(emailController.text, passwordController.text);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: appOrange,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text(
                      'Masuk',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 12),

                // BUTTON DAFTAR
                SizedBox(
                  width: double.infinity,
                  height: 43,
                  child: OutlinedButton(
                    onPressed: widget.onRegister,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: appBrown,
                      side: const BorderSide(
                        color: appBrown,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text(
                      'Daftar',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // EMAIL FIELD
  Widget emailField() {
    return Container(
      height: 43,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: TextField(
        controller: emailController,
        keyboardType: TextInputType.emailAddress,
        decoration: const InputDecoration(
          prefixIcon: Icon(
            Icons.account_circle_outlined,
            size: 20,
            color: Colors.black,
          ),
          hintText: 'Email',
          hintStyle: TextStyle(fontSize: 12),
          border: InputBorder.none,
        ),
      ),
    );
  }

  // PASSWORD FIELD
  Widget passwordField() {
    return Container(
      height: 43,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: TextField(
        controller: passwordController,
        obscureText: hidePassword,
        decoration: InputDecoration(
          prefixIcon: const Icon(
            Icons.lock_outline,
            size: 20,
            color: Colors.black,
          ),
          hintText: 'Sandi',
          hintStyle: const TextStyle(fontSize: 12),
          border: InputBorder.none,
          suffixIcon: IconButton(
            onPressed: () {
              setState(() {
                hidePassword = !hidePassword;
              });
            },
            icon: Icon(
              hidePassword
                  ? Icons.visibility_off_outlined
                  : Icons.visibility_outlined,
              size: 18,
              color: appBrown,
            ),
          ),
        ),
      ),
    );
  }
}