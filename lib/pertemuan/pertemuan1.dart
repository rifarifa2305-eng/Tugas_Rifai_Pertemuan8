import 'package:flutter/material.dart';

class Pertemuan1Page extends StatefulWidget {
  const Pertemuan1Page({super.key});

  @override
  State<Pertemuan1Page> createState() => _Pertemuan1PageState();
}

class _Pertemuan1PageState extends State<Pertemuan1Page> {
  // State untuk melacak tombol mana yang sedang ditekan (Animasi Membal)
  int? _pressedIndex;

  // Data List Project sesuai SS lu (Pertemuan 1-7)
  final List<Map<String, dynamic>> _myProjects = [
    {
      "title": "Pertemuan 1",
      "desc": "Introduction & Portfolio",
      "color": Colors.red,
    },
    {
      "title": "Pertemuan 2",
      "desc": "UI Design & Basic Widgets",
      "color": Colors.teal,
    },
    {
      "title": "Pertemuan 3",
      "desc": "Form, Input & Output",
      "color": Colors.indigo,
    },
    {
      "title": "Pertemuan 4",
      "desc": "Toast & Alert Dialog",
      "color": Colors.pink,
    },
    {
      "title": "Pertemuan 5",
      "desc": "State Management Dasar",
      "color": Colors.blue,
    },
    {
      "title": "Pertemuan 6",
      "desc": "Checkbox & Selection Logic",
      "color": Colors.green,
    },
    {
      "title": "Pertemuan 7",
      "desc": "Radio Button & Radio Group",
      "color": Colors.orange,
    },
  ];

  void _showDetail(String title, String desc) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        content: Text("Materi ini membahas tentang $desc di Flutter."),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Tutup"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: const Text(
          'Pertemuan 1: Introduction',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- BAGIAN PENGERTIAN FLUTTER ---
            const Text(
              "Apa itu Flutter?",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.blueAccent,
              ),
            ),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                  ),
                ],
              ),
              child: const Text(
                "Flutter adalah UI toolkit buatan Google untuk membangun aplikasi yang dikompilasi secara native untuk mobile, web, dan desktop hanya dengan satu basis kode (Single Codebase).",
                style: TextStyle(
                  fontSize: 14,
                  height: 1.5,
                  color: Colors.black87,
                ),
              ),
            ),

            const SizedBox(height: 30),

            // --- BAGIAN LIST PROJECT (PORTFOLIO) ---
            const Row(
              children: [
                Icon(Icons.rocket_launch, color: Colors.orange),
                SizedBox(width: 10),
                Text(
                  "My Learning Journey",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 15),

            // Membangun List Project secara dinamis
            Column(
              children: List.generate(_myProjects.length, (index) {
                final item = _myProjects[index];
                bool isPressed = _pressedIndex == index;

                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: GestureDetector(
                    onTapDown: (_) => setState(() => _pressedIndex = index),
                    onTapUp: (_) {
                      setState(() => _pressedIndex = null);
                      _showDetail(item['title'], item['desc']);
                    },
                    onTapCancel: () => setState(() => _pressedIndex = null),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 100),
                      // Animasi Membal: Skala mengecil saat ditekan
                      transform: Matrix4.identity()
                        ..scale(isPressed ? 0.96 : 1.0),
                      padding: const EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(15),
                        border: Border.all(
                          color: item['color'].withOpacity(0.3),
                          width: 1.5,
                        ),
                        boxShadow: [
                          if (!isPressed)
                            BoxShadow(
                              color: item['color'].withOpacity(0.1),
                              blurRadius: 8,
                              offset: const Offset(0, 4),
                            ),
                        ],
                      ),
                      child: Row(
                        children: [
                          CircleAvatar(
                            backgroundColor: item['color'].withOpacity(0.1),
                            child: Icon(
                              Icons.code,
                              color: item['color'],
                              size: 20,
                            ),
                          ),
                          const SizedBox(width: 15),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item['title'],
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                                Text(
                                  item['desc'],
                                  style: TextStyle(
                                    color: Colors.grey[600],
                                    fontSize: 13,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const Icon(
                            Icons.arrow_forward_ios,
                            size: 14,
                            color: Colors.grey,
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
