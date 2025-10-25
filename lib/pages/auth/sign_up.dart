import 'package:flutter/material.dart';
import 'role_selection.dart';
import 'sign_in.dart';
import 'package:flutter/gestures.dart';
import 'package:mobile_tubes/main.dart';
// Pastikan Anda sudah menambahkan 'font_awesome_flutter' di pubspec.yaml
// untuk ikon Google dan Facebook
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: SignUpScreen());
  }
}

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  // Variabel untuk mengelola status tampil/sembunyi kata sandi
  bool _isPasswordVisible = false;
  bool _isConfirmPasswordVisible = false;

  // Definisikan warna agar mudah diganti
  final Color primaryColor = const Color(0xFF2C2C4B);
  final Color fieldColor = const Color(0xFF3F3F5D);
  final Color buttonColor = const Color(0xFFF9A87B);
  final Color hintColor = const Color(0xFF9B9BB3);

  // --- INI ADALAH ACTION UNTUK TOMBOL DAFTAR ---
  void _handleDaftarClick() {
    // Anda bisa tambahkan validasi form di sini
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const RoleSelectionPage()),
    );

    // (Di aplikasi nyata, di sinilah Anda akan memanggil API, dll.)
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: primaryColor,
      // AppBar transparan agar background menyatu dengan status bar
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const BorotaraMotorsApp()),
            );
          },
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      // Gunakan SingleChildScrollView agar layar bisa di-scroll
      // saat keyboard muncul, menghindari error overflow
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32.0),
          child: Column(
            // Ratakan elemen ke kiri
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // 1. Teks Judul
              const Text(
                'Daftar',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),

              // 2. Teks Subjudul
              Text(
                'buat akun baru Anda',
                style: TextStyle(color: hintColor, fontSize: 16),
              ),
              const SizedBox(height: 40),

              // 3. Form Input
              _buildTextField(hint: 'Nama Lengkap', icon: Icons.person_outline),
              const SizedBox(height: 16),

              _buildTextField(
                hint: 'Email',
                icon: Icons.mail_outline,
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 16),

              _buildPasswordField(
                hint: 'Kata Sandi',
                isPasswordVisible: _isPasswordVisible,
                onToggleVisibility: () {
                  setState(() {
                    _isPasswordVisible = !_isPasswordVisible;
                  });
                },
              ),
              const SizedBox(height: 16),

              _buildPasswordField(
                hint: 'Konfirmasi Kata Sandi',
                isPasswordVisible: _isConfirmPasswordVisible,
                onToggleVisibility: () {
                  setState(() {
                    _isConfirmPasswordVisible = !_isConfirmPasswordVisible;
                  });
                },
              ),
              const SizedBox(height: 32),

              // 4. Tombol Daftar
              ElevatedButton(
                // Memanggil fungsi _handleDaftarClick saat ditekan
                onPressed: _handleDaftarClick,
                style: ElevatedButton.styleFrom(
                  backgroundColor: buttonColor,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  'Daftar',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: primaryColor,
                  ),
                ),
              ),
              const SizedBox(height: 32),

              //kalo mau pake social login, buka komen di bawah ini
              // 5. Pemisah "Or"
              // Row(
              //   children: [
              //     Expanded(child: Divider(color: fieldColor)),
              //     Padding(
              //       padding: const EdgeInsets.symmetric(horizontal: 16.0),
              //       child: Text('Or', style: TextStyle(color: hintColor)),
              //     ),
              //     Expanded(child: Divider(color: fieldColor)),
              //   ],
              // ),
              // const SizedBox(height: 32),

              // // 6. Tombol Social Login
              // Row(
              //   mainAxisAlignment: MainAxisAlignment.center,
              //   children: [
              //     SocialLoginButton(
              //       icon: FontAwesomeIcons.google,
              //       onPressed: () {
              //         // Aksi login Google
              //       },
              //       borderColor: fieldColor,
              //     ),
              //     const SizedBox(width: 24),
              //     SocialLoginButton(
              //       icon: FontAwesomeIcons.facebookF,
              //       onPressed: () {
              //         // Aksi login Facebook
              //       },
              //       borderColor: fieldColor,
              //     ),
              //   ],
              // ),
              // const SizedBox(height: 40),

              // 7. Teks "Sudah Punya Akun?"
              Center(
                child: Text.rich(
                  TextSpan(
                    text: 'Sudah Punya Akun? ',
                    style: TextStyle(color: hintColor, fontSize: 15),
                    children: [
                      TextSpan(
                        text: 'Masuk!',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                        // Menambahkan aksi klik pada teks "Masuk!"
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const SignInPage1(),
                              ),
                            );
                            // Navigator.push(context, MaterialPageRoute(...));
                          },
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20), // Padding bawah
            ],
          ),
        ),
      ),
    );
  }

  // Widget helper untuk TextField biasa
  Widget _buildTextField({
    required String hint,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextField(
      keyboardType: keyboardType,
      style: const TextStyle(color: Colors.white), // Warna teks input
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(color: hintColor),
        filled: true,
        fillColor: fieldColor,
        prefixIcon: Icon(icon, color: hintColor),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none, // Hilangkan border
        ),
      ),
    );
  }

  // Widget helper untuk TextField Kata Sandi
  Widget _buildPasswordField({
    required String hint,
    required bool isPasswordVisible,
    required VoidCallback onToggleVisibility,
  }) {
    return TextField(
      obscureText: !isPasswordVisible, // Menyembunyikan teks
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(color: hintColor),
        filled: true,
        fillColor: fieldColor,
        prefixIcon: Icon(Icons.lock_outline, color: hintColor),
        suffixIcon: IconButton(
          icon: Icon(
            // Ganti ikon berdasarkan status visible
            isPasswordVisible
                ? Icons.visibility_off_outlined
                : Icons.visibility_outlined,
            color: hintColor,
          ),
          onPressed: onToggleVisibility,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}

// Widget kustom untuk tombol social login
class SocialLoginButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;
  final Color borderColor;

  const SocialLoginButton({
    super.key,
    required this.icon,
    required this.onPressed,
    required this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        padding: const EdgeInsets.all(16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        side: BorderSide(color: borderColor),
      ),
      child: FaIcon(
        icon,
        size: 24,
        color: Colors.white, // Ikon warna putih
      ),
    );
  }
}
