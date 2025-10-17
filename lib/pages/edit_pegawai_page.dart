import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../services/api_service.dart';

class EditPegawaiPage extends StatefulWidget {
  final Map<String, dynamic> pegawai;
  const EditPegawaiPage({super.key, required this.pegawai});

  @override
  State<EditPegawaiPage> createState() => _EditPegawaiPageState();
}

class _EditPegawaiPageState extends State<EditPegawaiPage> {
  late TextEditingController _namaController;
  late TextEditingController _jabatanController;
  late TextEditingController _gajiController;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _namaController = TextEditingController(text: widget.pegawai['nama']);
    _jabatanController = TextEditingController(text: widget.pegawai['jabatan']);
    _gajiController = TextEditingController(
      text: widget.pegawai['gaji'].toString(),
    );
  }

  Future<void> _editPegawai() async {
    setState(() => _isLoading = true);
    final res = await ApiService.editPegawai(
      widget.pegawai['id'].toString(),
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
          "Edit Pegawai",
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
              "Perbarui Data",
              style: GoogleFonts.poppins(
                color: const Color(0xFF2D4F4A),
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              "Pastikan informasi pegawai sudah benar.",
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
                  onPressed: _editPegawai,
                  style: _buttonStyle(),
                  child: const Text("Perbarui Data"),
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
