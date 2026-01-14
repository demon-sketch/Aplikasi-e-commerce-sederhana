import 'package:flutter/material.dart';
import 'package:flutter_application_1/Screen/login.dart';
import 'package:google_fonts/google_fonts.dart';
import 'register.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Kita tidak pakai background color di sini karena akan ditimpa gambar
      body: Stack(
        children: [
          // --- 1. BACKGROUND IMAGE FULL SCREEN ---
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: const BoxDecoration(
              image: DecorationImage(
                // Ganti dengan 'AssetImage("assets/gambar_kamu.png")' jika pakai file lokal
                image: NetworkImage(
                  'https://images.unsplash.com/photo-1594035910387-fea47794261f?q=80&w=1887&auto=format&fit=crop', 
                ),
                fit: BoxFit.cover, // <--- Ini kuncinya agar gambar memenuhi layar
              ),
            ),
          ),

          // --- 2. GRADIENT OVERLAY (Bayangan Hitam) ---
          // Agar tulisan putih di atas gambar lebih mudah dibaca
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black.withOpacity(0.3), // Atas: agak transparan
                  Colors.black.withOpacity(0.9), // Bawah: hitam pekat
                ],
                stops: const [0.4, 1.0], // Gradasi mulai gelap di 40% ke bawah
              ),
            ),
          ),

          // --- 3. KONTEN (LOGO & TOMBOL) ---
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween, // Logo di atas, Tombol di bawah
                children: [
                  // --- BAGIAN ATAS: LOGO ---
                  Column(
                    children: [
                      const SizedBox(height: 50), // Jarak dari atas
                      const Icon(
                        Icons.local_mall_outlined,
                        color: Colors.white,
                        size: 50,
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'LUXURY',
                        style: GoogleFonts.cinzel(
                          color: Colors.white,
                          fontSize: 16,
                          letterSpacing: 5.0,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Text(
                        'PERFUME',
                        style: GoogleFonts.cinzel(
                          color: Colors.white,
                          fontSize: 32,
                          letterSpacing: 2.0,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),

                  // --- BAGIAN BAWAH: TOMBOL ---
                  Column(
                    children: [
                      // Tombol Login
                      SizedBox(
                        width: double.infinity,
                        height: 55,
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.pushReplacement(
                              context, 
                              MaterialPageRoute(builder: (context) => const LoginPage())
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFD69E2E), // Warna Emas
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                            elevation: 5,
                          ),
                          child: const Text(
                            'Login',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                      
                      const SizedBox(height: 20),
                      
                      // Teks Sign Up
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text(
                            "Don't have account? ",
                            style: TextStyle(
                              color: Colors.white70, // Putih agak transparan
                              fontSize: 14,
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (context) => const RegisterPage())
                              );
                            },
                            child: const Text(
                              "Sign Up",
                              style: TextStyle(
                                color: Color(0xFFD69E2E), // Warna Emas
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 30), // Jarak dari bawah layar
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}