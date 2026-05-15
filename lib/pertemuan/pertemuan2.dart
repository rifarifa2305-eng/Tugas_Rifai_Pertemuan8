import 'package:flutter/material.dart';

class Pertemuan2Page extends StatefulWidget {
  const Pertemuan2Page({super.key});

  @override
  State<Pertemuan2Page> createState() => _Pertemuan2PageState();
}

class _Pertemuan2PageState extends State<Pertemuan2Page> {
  // State untuk demo Stateful Widget (PPT Hal 13)
  int _counter = 0;
  bool _isBouncing = false;

  void _showSnackbar(String pesan, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          pesan,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        behavior: SnackBarBehavior.floating,
        backgroundColor: color,
        duration: const Duration(milliseconds: 900),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7FC), // Background soft pro
      appBar: AppBar(
        title: const Text(
          'UI Design & Widgets',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.indigoAccent,
        foregroundColor: Colors.white,
        centerTitle: true,
        elevation: 0, // Flat design
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. HEADER PENGANTAR (Stateless Display)
            _buildProCardHeader(),

            const SizedBox(height: 25),

            // 2. PRINSIP STYLE GUIDE (PPT Hal 8)
            _buildSectionTitle("Prinsip Style Guide"),
            const SizedBox(height: 10),
            Row(
              children: [
                _buildAnimatedMenu(
                  "Konsistensi",
                  Icons.auto_awesome_mosaic,
                  Colors.blue,
                ),
                const SizedBox(width: 12),
                _buildAnimatedMenu(
                  "Visi & Misi",
                  Icons.rocket_launch,
                  Colors.purple,
                ),
                const SizedBox(width: 12),
                _buildAnimatedMenu(
                  "Panduan",
                  Icons.menu_book_rounded,
                  Colors.teal,
                ),
              ],
            ),

            const SizedBox(height: 25),

            // 3. DEMO STATEFUL INTERACTION (PPT Hal 13)
            _buildSectionTitle("Demo: Stateful Interaction"),
            const SizedBox(height: 10),
            _buildCounterCard(),

            const SizedBox(height: 25),

            // 4. KATEGORI WIDGET LIST (PPT Hal 14-18)
            _buildSectionTitle("Kategori Utama Widget"),
            const SizedBox(height: 10),
            _buildCategoryItem(
              "Layout Widget",
              "Row, Column, Stack, Container",
              Icons.layers,
              Colors.orange,
            ),
            _buildCategoryItem(
              "Input Widget",
              "TextField, Checkbox, Dropdown",
              Icons.edit_note,
              Colors.green,
            ),
            _buildCategoryItem(
              "Display Widget",
              "Text, Image, Icon, Card",
              Icons.image,
              Colors.redAccent,
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // --- HELPER WIDGETS ---

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.bold,
        color: Colors.black87,
      ),
    );
  }

  Widget _buildProCardHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Colors.indigoAccent, Colors.blueAccent],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.indigoAccent.withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "What is UI Design?",
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 8),
          Text(
            "Metode untuk menciptakan produk digital agar enak dilihat dan berfungsi sebagai penghubung pengguna.",
            style: TextStyle(color: Colors.white70, fontSize: 13),
          ),
        ],
      ),
    );
  }

  Widget _buildAnimatedMenu(String label, IconData icon, Color color) {
    return Expanded(
      child: InkWell(
        onTap: () => _showSnackbar("Prinsip: $label", color),
        borderRadius: BorderRadius.circular(12),
        child: Ink(
          padding: const EdgeInsets.symmetric(vertical: 18),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: color.withOpacity(0.3)),
          ),
          child: Column(
            children: [
              Icon(icon, color: color, size: 28),
              const SizedBox(height: 8),
              Text(
                label,
                style: TextStyle(
                  color: color,
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCounterCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10),
        ],
      ),
      child: Column(
        children: [
          const Text(
            "Tampilan Dinamis (Bisa Berubah)",
            style: TextStyle(color: Colors.grey),
          ),
          Text(
            "$_counter",
            style: const TextStyle(
              fontSize: 60,
              fontWeight: FontWeight.bold,
              color: Colors.indigoAccent,
            ),
          ),
          const SizedBox(height: 15),

          GestureDetector(
            onTapDown: (_) => setState(() => _isBouncing = true),
            onTapUp: (_) {
              setState(() {
                _isBouncing = false;
                _counter++;
              });
            },
            onTapCancel: () => setState(() => _isBouncing = false),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 100),
              transform: Matrix4.identity()..scale(_isBouncing ? 0.92 : 1.0),
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
              decoration: BoxDecoration(
                color: Colors.indigoAccent,
                borderRadius: BorderRadius.circular(30),
                boxShadow: [
                  if (!_isBouncing)
                    BoxShadow(
                      color: Colors.indigoAccent.withOpacity(0.3),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                ],
              ),
              child: const Text(
                "TAMBAH ANGKA",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.1,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryItem(
    String title,
    String subt,
    IconData icon,
    Color color,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
        side: BorderSide(color: Colors.grey.withOpacity(0.2)),
      ),
      child: ListTile(
        onTap: () => _showSnackbar("Kategori $title terpilih", color),
        leading: CircleAvatar(
          backgroundColor: color.withOpacity(0.1),
          child: Icon(icon, color: color, size: 20),
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
        ),
        subtitle: Text(subt, style: const TextStyle(fontSize: 12)),
        trailing: const Icon(Icons.chevron_right, size: 18),
      ),
    );
  }
}
