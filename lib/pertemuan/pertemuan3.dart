import 'package:flutter/material.dart';

class Pertemuan3Page extends StatefulWidget {
  const Pertemuan3Page({super.key});

  @override
  State<Pertemuan3Page> createState() => _Pertemuan3PageState();
}

class _Pertemuan3PageState extends State<Pertemuan3Page> {
  // Controller untuk menangkap input
  final TextEditingController _namaController = TextEditingController();
  final TextEditingController _nimController = TextEditingController();

  // State variabel
  String _jenjangSelected = 'S1';
  bool _isDataVisible = false;
  bool _isPressed = false;

  // Variabel penampung output
  String _outNama = "";
  String _outNim = "";
  String _outJenjang = "";

  void _prosesData() {
    setState(() {
      if (_namaController.text.isEmpty || _nimController.text.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text("Lengkapi datanya dulu bro!"),
            backgroundColor: Colors.orangeAccent,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        );
        _isDataVisible = false;
      } else {
        _outNama = _namaController.text;
        _outNim = _nimController.text;
        _outJenjang = _jenjangSelected;
        _isDataVisible = true;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(
        0xFFF0F4F3,
      ), // Background abu kehijauan tipis
      appBar: AppBar(
        title: const Text(
          'Form Input Mahasiswa',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF00B4DB), Color(0xFF0083B0)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        foregroundColor: Colors.white,
        centerTitle: true,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Input Data Diri",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF0083B0),
              ),
            ),
            const SizedBox(height: 15),

            // --- KARTU FORM INPUT ---
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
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
                  _buildStyledField(
                    _namaController,
                    "Nama Lengkap",
                    Icons.person_rounded,
                  ),
                  const SizedBox(height: 15),
                  _buildStyledField(
                    _nimController,
                    "NIM",
                    Icons.badge_rounded,
                    isNumber: true,
                  ),
                  const SizedBox(height: 15),

                  // Dropdown Styled
                  DropdownButtonFormField<String>(
                    value: _jenjangSelected,
                    decoration: InputDecoration(
                      labelText: "Jenjang Studi",
                      prefixIcon: const Icon(
                        Icons.school_rounded,
                        color: Color(0xFF0083B0),
                      ),
                      filled: true,
                      fillColor: const Color(0xFFF9FAFB),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    items: ['D3', 'S1', 'S2']
                        .map((v) => DropdownMenuItem(value: v, child: Text(v)))
                        .toList(),
                    onChanged: (val) => setState(() => _jenjangSelected = val!),
                  ),

                  const SizedBox(height: 25),

                  // TOMBOL GRADIENT (Bounce Effect)
                  GestureDetector(
                    onTapDown: (_) => setState(() => _isPressed = true),
                    onTapUp: (_) {
                      setState(() => _isPressed = false);
                      _prosesData();
                    },
                    onTapCancel: () => setState(() => _isPressed = false),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 100),
                      transform: Matrix4.identity()
                        ..scale(_isPressed ? 0.95 : 1.0),
                      height: 55,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF00B4DB), Color(0xFF0083B0)],
                        ),
                        borderRadius: BorderRadius.circular(15),
                        boxShadow: [
                          if (!_isPressed)
                            BoxShadow(
                              color: const Color(0xFF00B4DB).withOpacity(0.3),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                        ],
                      ),
                      child: const Center(
                        child: Text(
                          "TAMPILKAN DATA",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.2,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            // --- KARTU HASIL (OUTPUT) ---
            if (_isDataVisible) ...[
              const Text(
                "Hasil Konfirmasi:",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              _buildOutputCard(),
            ],
          ],
        ),
      ),
    );
  }

  // --- WIDGET HELPERS ---

  Widget _buildStyledField(
    TextEditingController ctrl,
    String label,
    IconData icon, {
    bool isNumber = false,
  }) {
    return TextField(
      controller: ctrl,
      keyboardType: isNumber ? TextInputType.number : TextInputType.text,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: const Color(0xFF0083B0)),
        filled: true,
        fillColor: const Color(0xFFF9FAFB),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFF00B4DB), width: 1.5),
        ),
      ),
    );
  }

  Widget _buildOutputCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFE0F7FA),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFF00B4DB).withOpacity(0.2)),
      ),
      child: Column(
        children: [
          _buildResultRow("Nama", _outNama),
          const Divider(height: 20),
          _buildResultRow("NIM", _outNim),
          const Divider(height: 20),
          _buildResultRow("Jenjang", _outJenjang),
        ],
      ),
    );
  }

  Widget _buildResultRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: Color(0xFF0083B0),
            fontWeight: FontWeight.w600,
          ),
        ),
        Text(
          value,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
      ],
    );
  }
}
