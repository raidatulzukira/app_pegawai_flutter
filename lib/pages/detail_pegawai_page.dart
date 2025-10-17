import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class DetailPegawaiPage extends StatefulWidget {
  final Map<String, dynamic> pegawai;

  const DetailPegawaiPage({super.key, required this.pegawai});

  @override
  State<DetailPegawaiPage> createState() => _DetailPegawaiPageState();
}

class _DetailPegawaiPageState extends State<DetailPegawaiPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeIn),
    );
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
    );

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final pegawai = widget.pegawai;
    return Scaffold(
      backgroundColor: const Color(0xFFFDFCF8),
      appBar: AppBar(
        title: Text(
          "Detail Pegawai",
          style: GoogleFonts.poppins(
            color: const Color(0xFF2D4F4A),
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Color(0xFF2D4F4A)),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header Kartu Profil
            FadeTransition(
              opacity: _fadeAnimation,
              child: Container(
                width: double.infinity,
                margin: const EdgeInsets.all(20),
                padding: const EdgeInsets.symmetric(vertical: 30),
                decoration: BoxDecoration(
                  color: const Color(0xFFD3E4E1),
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 15,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 50,
                      backgroundColor: const Color(0xFFFDFCF8),
                      child: Text(
                        pegawai['nama']?.substring(0, 1).toUpperCase() ?? '?',
                        style: GoogleFonts.poppins(
                          color: const Color(0xFF2D4F4A),
                          fontWeight: FontWeight.bold,
                          fontSize: 48,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      pegawai['nama'] ?? 'Tanpa Nama',
                      style: GoogleFonts.poppins(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF2D4F4A),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      pegawai['jabatan'] ?? 'Tanpa Jabatan',
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        color: Colors.black54,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 10),

            // Bagian Detail Informasi
            SlideTransition(
              position: _slideAnimation,
              child: FadeTransition(
                opacity: _fadeAnimation,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Informasi Lengkap",
                        style: GoogleFonts.poppins(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF2D4F4A),
                        ),
                      ),
                      const SizedBox(height: 16),
                      _buildDetailRow(
                        icon: Icons.person_outline,
                        label: "Nama Lengkap",
                        value: pegawai['nama'] ?? '-',
                      ),
                      const Divider(height: 32),
                      _buildDetailRow(
                        icon: Icons.work_outline,
                        label: "Jabatan",
                        value: pegawai['jabatan'] ?? '-',
                      ),
                      const Divider(height: 32),
                      _buildDetailRow(
                        icon: Icons.attach_money_outlined,
                        label: "Gaji",
                        value: "Rp${pegawai['gaji'] ?? '0'}",
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget kustom untuk baris detail
  Widget _buildDetailRow({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Row(
      children: [
        Icon(icon, color: Colors.grey, size: 28),
        const SizedBox(width: 20),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: GoogleFonts.poppins(color: Colors.black54, fontSize: 14),
            ),
            const SizedBox(height: 2),
            Text(
              value,
              style: GoogleFonts.poppins(
                color: const Color(0xFF2D4F4A),
                fontWeight: FontWeight.w600,
                fontSize: 16,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
