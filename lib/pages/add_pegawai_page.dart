import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../services/api_service.dart';
import 'home_page.dart';

class AddPegawaiPage extends StatefulWidget {
  const AddPegawaiPage({super.key});

  @override
  State<AddPegawaiPage> createState() => _AddPegawaiPageState();
}

class _AddPegawaiPageState extends State<AddPegawaiPage> {
  final _namaController = TextEditingController();
  final _jabatanController = TextEditingController();
  final _gajiController = TextEditingController();
  bool _isLoading = false;

  Future<void> _addPegawai() async {
    if (_namaController.text.isEmpty ||
        _jabatanController.text.isEmpty ||
        _gajiController.text.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Semua field wajib diisi")));
      return;
    }

    setState(() => _isLoading = true);
    final res = await ApiService.addPegawai(
      _namaController.text,
      _jabatanController.text,
      _gajiController.text,
    );
    setState(() => _isLoading = false);

    if (mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(res['message'])));

      if (res['isSuccess']) {
        // Cukup pop, karena HomePage akan refresh datanya
        Navigator.pop(context);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDFCF8),
      appBar: AppBar(
        title: Text(
          "Tambah Pegawai",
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
        padding: const EdgeInsets.all(28.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Data Pegawai Baru",
              style: GoogleFonts.poppins(
                color: const Color(0xFF2D4F4A),
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              "Silakan isi semua informasi di bawah ini.",
              style: GoogleFonts.poppins(color: Colors.black54, fontSize: 16),
            ),
            const SizedBox(height: 40),
            _buildTextField(
              controller: _namaController,
              label: "Nama Pegawai",
              icon: Icons.person_outline,
            ),
            const SizedBox(height: 16),
            _buildTextField(
              controller: _jabatanController,
              label: "Jabatan",
              icon: Icons.work_outline,
            ),
            const SizedBox(height: 16),
            _buildTextField(
              controller: _gajiController,
              label: "Gaji",
              icon: Icons.attach_money_outlined,
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 40),
            _isLoading
                ? const Center(child: CircularProgressIndicator())
                : ElevatedButton(
                  onPressed: _addPegawai,
                  style: _buttonStyle(),
                  child: const Text("Simpan Data"),
                ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: GoogleFonts.poppins(color: Colors.black54),
        prefixIcon: Icon(icon, color: Colors.grey),
        filled: true,
        fillColor: Colors.grey.withOpacity(0.1),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFF58A59A)),
        ),
      ),
    );
  }

  ButtonStyle _buttonStyle() {
    return ElevatedButton.styleFrom(
      backgroundColor: const Color(0xFF2D4F4A),
      foregroundColor: Colors.white,
      minimumSize: const Size(double.infinity, 56),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      textStyle: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w600),
    );
  }
}
