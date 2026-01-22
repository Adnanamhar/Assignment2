import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'theater_screen.dart';
import 'signup_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _isPasswordVisible = false;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      // Background scaffold diset di main.dart, kita asumsikan hitam
      body: Stack(
        children: [
          // 1. Gambar Background (Theater) - Setengah Layar
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: size.height * 0.4, // Hanya 40% atas
            child: Image.asset(
              'assets/images/theater.jpg', // Ganti dengan path Anda
              fit: BoxFit.cover,
            ),
          ),

          // 2. Overlay Gelap (untuk gambar background)
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: size.height * 0.4,
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.black.withOpacity(0.8),
                    Colors.black.withOpacity(0.6),
                    Colors.black.withOpacity(0.8),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
          ),

          // 3. Konten Form
          SafeArea(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Beri jarak agar konten dimulai di bawah area gambar
                    SizedBox(height: size.height * 0.25),

                    // Teks Login
                    Text(
                      'Login',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.poppins(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      "Let's get started",
                      textAlign: TextAlign.center,
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        color: Colors.grey[300],
                      ),
                    ),
                    const SizedBox(height: 32),

                    // Form Email
                    _buildTextField(hint: 'Email', icon: Icons.email_outlined),
                    const SizedBox(height: 16),

                    // Form Password
                    _buildTextField(
                      hint: 'Password',
                      icon: Icons.lock_outline,
                      isPassword: true,
                    ),
                    const SizedBox(height: 12),

                    // Forgot Password
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: () {},
                        child: Text(
                          'Forgot Password?',
                          style: GoogleFonts.poppins(color: Colors.blue[300]),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Tombol Login
                    ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const TheaterScreen(),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF3A3F51), // Warna gelap
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text(
                        'Login',
                        style: GoogleFonts.poppins(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Divider "Or"
                    _buildDivider(),
                    const SizedBox(height: 24),

                    // Tombol Social Media
                    _buildSocialButton(
                      text: 'Login With Google',
                      assetPath:
                          'assets/images/google_logo.png', // Ganti dg nama file Anda
                      onPressed: () {},
                    ),
                    const SizedBox(height: 16),
                    _buildSocialButton(
                      text: 'Login with Facebook',
                      assetPath:
                          'assets/images/facebook_logo.png', // Ganti dg nama file Anda
                      onPressed: () {},
                    ),
                    const SizedBox(height: 32),

                    // Link Sign-up
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Don't have an account? ",
                          style: GoogleFonts.poppins(color: Colors.grey[300]),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const SignupScreen(),
                              ),
                            );
                          },
                          child: Text(
                            'Register here',
                            style: GoogleFonts.poppins(
                              color: Colors.blue[300],
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Widget Helper untuk TextField
  Widget _buildTextField({
    required String hint,
    required IconData icon,
    bool isPassword = false,
  }) {
    return TextField(
      obscureText: isPassword ? !_isPasswordVisible : false,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(color: Colors.grey[400]),
        prefixIcon: Icon(icon, color: Colors.grey[400]),
        suffixIcon: isPassword
            ? IconButton(
                icon: Icon(
                  _isPasswordVisible ? Icons.visibility_off : Icons.visibility,
                  color: Colors.grey[400],
                ),
                onPressed: () {
                  setState(() {
                    _isPasswordVisible = !_isPasswordVisible;
                  });
                },
              )
            : null,
        filled: true,
        fillColor: Colors.white.withOpacity(0.1),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  // --- FUNGSI TOMBOL SOSIAL DIPERBARUI ---
  Widget _buildSocialButton({
    required String text,
    required String assetPath,
    required VoidCallback onPressed,
  }) {
    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        padding: const EdgeInsets.symmetric(
          vertical: 14,
          horizontal: 16,
        ), // Padding untuk tombol
        side: const BorderSide(color: Colors.white54),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      child: Stack(
        // Gunakan Stack untuk menumpuk ikon dan teks
        alignment: Alignment.center,
        children: [
          // Teks di tengah
          Center(
            child: Text(
              text,
              style: GoogleFonts.poppins(color: Colors.white, fontSize: 16),
            ),
          ),
          // Ikon di kiri
          Positioned(
            left: 0, // Menempel di kiri (relative to padding)
            child: Image.asset(assetPath, height: 24, width: 24),
          ),
        ],
      ),
    );
  }

  // Widget Helper untuk Divider
  Widget _buildDivider() {
    return Row(
      children: [
        const Expanded(child: Divider(color: Colors.white54)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text('Or', style: GoogleFonts.poppins(color: Colors.white54)),
        ),
        const Expanded(child: Divider(color: Colors.white54)),
      ],
    );
  }
}
