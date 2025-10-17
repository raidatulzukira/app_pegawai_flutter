import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'login_page.dart'; // Pastikan file ini ada

class GetStartedPage extends StatefulWidget {
  const GetStartedPage({super.key});

  @override
  State<GetStartedPage> createState() => _GetStartedPageState();
}

class _GetStartedPageState extends State<GetStartedPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeIn),
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.5),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOutCubic),
    );

    // Mulai animasi saat halaman dimuat
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Ukuran layar untuk penyesuaian layout
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: const Color(0xFFFDFCF8), // Latar belakang Off-White
      body: Stack(
        children: [
          // Bagian Atas: Ilustrasi dengan animasi fade
          SafeArea(
            child: FadeTransition(
              opacity: _fadeAnimation,
              child: Align(
                alignment: Alignment.topCenter,
                child: Padding(
                  padding: EdgeInsets.only(
                    top: size.height * 0.05,
                    left: 24,
                    right: 24,
                  ),
                  child: Image.asset(
                    'assets/images/get_started.jpg', // ganti sesuai file kamu
                    height: size.height * 0.45,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),
          ),

          // Bagian Bawah: Panel Konten dengan animasi slide
          SlideTransition(
            position: _slideAnimation,
            child: Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                height: size.height * 0.45,
                width: double.infinity, // Memastikan container memenuhi lebar
                padding: const EdgeInsets.symmetric(
                  horizontal: 32.0,
                ), // Padding horizontal
                decoration: const BoxDecoration(
                  color: Color(0xFFD3E4E1), // Warna Sage Green lembut
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(50),
                    topRight: Radius.circular(50),
                  ),
                ),
                // --- PERBAIKAN DIMULAI DI SINI ---
                // Bungkus Column dengan SingleChildScrollView agar bisa di-scroll
                child: SingleChildScrollView(
                  child: Padding(
                    // Beri padding vertikal di dalam area scroll
                    padding: const EdgeInsets.only(top: 32.0, bottom: 32.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        // Judul
                        Text(
                          "Selamat Datang!",
                          style: GoogleFonts.poppins(
                            color: const Color(0xFF2D4F4A), // Teal tua
                            fontSize: 35,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 16),

                        // Deskripsi
                        Text(
                          "Kelola data pegawai Anda dengan mudah dan efisien.",
                          textAlign: TextAlign.center,
                          style: GoogleFonts.poppins(
                            color: const Color(0xFF2D4F4A).withOpacity(0.8),
                            fontSize: 15,
                            height: 1.5,
                          ),
                        ),

                        // Ganti Spacer dengan SizedBox agar bekerja di dalam SingleChildScrollView
                        SizedBox(height: size.height * 0.05),

                        // Tombol Get Started Premium
                        ElevatedButton(
                          onPressed: () {
                            Navigator.pushReplacement(
                              context,
                              PageRouteBuilder(
                                pageBuilder: (_, __, ___) => const LoginPage(),
                                transitionDuration: const Duration(
                                  milliseconds: 500,
                                ),
                                transitionsBuilder:
                                    (_, animation, __, child) => FadeTransition(
                                      opacity: animation,
                                      child: child,
                                    ),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor:
                                Colors.transparent, // Transparan untuk gradasi
                            padding: EdgeInsets.zero, // Hapus padding default
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(18),
                            ),
                            shadowColor: const Color(
                              0xFF2D4F4A,
                            ).withOpacity(0.5),
                            elevation: 10,
                          ),
                          child: Ink(
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [Color(0xFF58A59A), Color(0xFF2D4F4A)],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              borderRadius: BorderRadius.circular(18),
                            ),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                vertical: 16,
                                horizontal: 36,
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    "Mulai Sekarang",
                                    style: GoogleFonts.poppins(
                                      color: Colors.white,
                                      fontSize: 18,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  const Icon(
                                    Icons.arrow_forward_ios,
                                    color: Colors.white,
                                    size: 16,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                // --- PERBAIKAN BERAKHIR DI SINI ---
              ),
            ),
          ),
        ],
      ),
    );
  }
}
