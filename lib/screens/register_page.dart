import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  // Palet Warna Deep Olive
  static const Color primaryOlive = Color(0xFF3E462D); // Warna Utama
  static const Color softBeige = Color(0xFFF8F7F2);    // Background
  static const Color borderStroke = Color(0xFFE2E2E2); // Warna Garis Input

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: softBeige,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: primaryOlive, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 32.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              // Header Section
              Text(
                "Registration",
                style: GoogleFonts.dmSerifDisplay(
                  fontSize: 34,
                  color: primaryOlive,
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                "Please enter your details to create an account and start your beauty journey.",
                style: GoogleFonts.inter(
                  fontSize: 14,
                  color: primaryOlive.withOpacity(0.6),
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 48),

              // Form Section
              _buildInputLabel("FULL NAME"),
              _buildCustomTextField(hint: "e.g. Andre Joice", icon: Icons.person_outline),
              
              const SizedBox(height: 24),
              _buildInputLabel("EMAIL ADDRESS"),
              _buildCustomTextField(hint: "name@example.com", icon: Icons.mail_outlined),

              const SizedBox(height: 24),
              _buildInputLabel("PHONE NUMBER"),
              _buildCustomTextField(hint: "812 3456 7890", icon: Icons.phone_android_outlined, prefix: "+62 "),

              const SizedBox(height: 24),
              _buildInputLabel("PASSWORD"),
              _buildCustomTextField(hint: "••••••••", icon: Icons.lock_outline, isPassword: true),

              const SizedBox(height: 48),

              // Action Button
              SizedBox(
                width: double.infinity,
                height: 58,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryOlive,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: Text(
                    "CREATE ACCOUNT",
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.5,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  // Helper untuk Label (agar konsisten)
  Widget _buildInputLabel(String label) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 8),
      child: Text(
        label,
        style: GoogleFonts.inter(
          fontSize: 10,
          fontWeight: FontWeight.w800,
          color: primaryOlive.withOpacity(0.5),
          letterSpacing: 1.5,
        ),
      ),
    );
  }

  // Helper untuk TextField yang lebih presisi
  Widget _buildCustomTextField({required String hint, required IconData icon, bool isPassword = false, String? prefix}) {
    return TextField(
      obscureText: isPassword,
      cursorColor: primaryOlive,
      style: GoogleFonts.inter(fontSize: 15, color: primaryOlive),
      decoration: InputDecoration(
        prefixIcon: prefix != null 
          ? Container(
              width: 60,
              alignment: Alignment.center,
              child: Text(prefix, style: const TextStyle(fontWeight: FontWeight.bold, color: primaryOlive)),
            )
          : Icon(icon, color: primaryOlive.withOpacity(0.4), size: 22),
        hintText: hint,
        hintStyle: TextStyle(color: primaryOlive.withOpacity(0.2)),
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(vertical: 18, horizontal: 16),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: borderStroke, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: primaryOlive, width: 1.5),
        ),
      ),
    );
  }
}