import 'package:app_pegawai_flutter/pages/detail_pegawai_page.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart'; // Tambahkan dependency ini
import '../services/api_service.dart';
import 'add_pegawai_page.dart';
import 'edit_pegawai_page.dart';
import 'login_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late Future<List<dynamic>> _pegawaiFuture;
  String _username = "Pengguna";

  @override
  void initState() {
    super.initState();
    _loadUsername();
    _refreshData();
  }

  Future<void> _loadUsername() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _username = prefs.getString('username') ?? "Pengguna";
    });
  }

  Future<void> _refreshData() async {
    setState(() {
      _pegawaiFuture = ApiService.getPegawai();
    });
  }

  Future<void> _deletePegawai(String id) async {
    final confirm = await _showCustomDialog(
      context: context,
      title: "Konfirmasi Hapus",
      content: "Anda yakin ingin menghapus data pegawai ini?",
      confirmText: "Hapus",
    );

    if (confirm == true) {
      final res = await ApiService.deletePegawai(id);
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(res['message'])));
        _refreshData();
      }
    }
  }

  Future<void> _logout() async {
    final confirmLogout = await _showCustomDialog(
      context: context,
      title: "Konfirmasi Logout",
      content: "Anda yakin ingin keluar dari akun ini?",
      confirmText: "Keluar",
    );

    if (confirmLogout == true) {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.clear();

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Anda berhasil logout"),
            behavior: SnackBarBehavior.floating,
          ),
        );
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (_) => const LoginPage()),
          (route) => false,
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDFCF8),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          "Dashboard",
          style: GoogleFonts.poppins(
            color: const Color(0xFF2D4F4A),
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout_outlined, color: Color(0xFF2D4F4A)),
            tooltip: 'Logout',
            onPressed: _logout,
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _refreshData,
        color: const Color(0xFF2D4F4A),
        child: CustomScrollView(
          slivers: [
            // Header
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24.0,
                  vertical: 16.0,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Halo, $_username!",
                      style: GoogleFonts.poppins(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF2D4F4A),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "Berikut adalah daftar pegawai Anda.",
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        color: Colors.black54,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // List Pegawai
            FutureBuilder<List<dynamic>>(
              future: _pegawaiFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const SliverFillRemaining(
                    child: Center(child: CircularProgressIndicator()),
                  );
                }
                if (snapshot.hasError) {
                  return const SliverFillRemaining(
                    child: Center(child: Text("Gagal memuat data")),
                  );
                }
                final data = snapshot.data!;
                if (data.isEmpty) {
                  return SliverFillRemaining(
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.people_outline,
                            size: 80,
                            color: Colors.grey[300],
                          ),
                          const SizedBox(height: 16),
                          Text(
                            "Belum ada data pegawai",
                            style: GoogleFonts.poppins(
                              color: Colors.black54,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }
                return AnimationLimiter(
                  child: SliverPadding(
                    padding: const EdgeInsets.all(16.0),
                    sliver: SliverList.builder(
                      itemCount: data.length,
                      itemBuilder: (context, i) {
                        final p = data[i];
                        return AnimationConfiguration.staggeredList(
                          position: i,
                          duration: const Duration(milliseconds: 375),
                          child: SlideAnimation(
                            verticalOffset: 50.0,
                            child: FadeInAnimation(child: _buildPegawaiCard(p)),
                          ),
                        );
                      },
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF2D4F4A),
        foregroundColor: Colors.white,
        onPressed:
            () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const AddPegawaiPage()),
            ).then((_) => _refreshData()),
        child: const Icon(Icons.add),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    );
  }

  // Kartu Pegawai Kustom
  Widget _buildPegawaiCard(Map<String, dynamic> p) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 28,
            backgroundColor: Color(0xFFD3E4E1),
            child: Text(
              p['nama']?.substring(0, 1).toUpperCase() ?? '?',
              style: GoogleFonts.poppins(
                color: Color(0xFF2D4F4A),
                fontWeight: FontWeight.bold,
                fontSize: 24,
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  p['nama'] ?? 'Tanpa Nama',
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: const Color(0xFF2D4F4A),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  p['jabatan'] ?? 'Tanpa Jabatan',
                  style: GoogleFonts.poppins(color: Colors.black54),
                ),
                Text(
                  "Rp${p['gaji']}",
                  style: GoogleFonts.poppins(
                    color: Colors.black54,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.edit_outlined, color: Colors.blueGrey),
            onPressed:
                () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => EditPegawaiPage(pegawai: p),
                  ),
                ).then((_) => _refreshData()),
          ),
          IconButton(
            icon: const Icon(Icons.visibility_outlined, color: Colors.teal),
            onPressed:
                () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => DetailPegawaiPage(pegawai: p),
                  ),
                ),
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
            onPressed: () => _deletePegawai(p['id'].toString()),
          ),
        ],
      ),
    );
  }

  // Dialog Kustom
  Future<bool?> _showCustomDialog({
    required BuildContext context,
    required String title,
    required String content,
    required String confirmText,
  }) {
    return showDialog<bool>(
      context: context,
      builder:
          (context) => AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            title: Text(
              title,
              style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
            ),
            content: Text(content, style: GoogleFonts.poppins()),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: Text(
                  "Batal",
                  style: GoogleFonts.poppins(color: Colors.grey),
                ),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor:
                      confirmText == "Hapus"
                          ? Colors.redAccent
                          : const Color(0xFF2D4F4A),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: () => Navigator.pop(context, true),
                child: Text(
                  confirmText,
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
    );
  }
}
