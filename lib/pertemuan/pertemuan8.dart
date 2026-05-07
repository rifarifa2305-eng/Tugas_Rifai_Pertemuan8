import 'package:flutter/material.dart';

class AutocompleteSpinnerPage extends StatefulWidget {
  @override
  _AutocompleteSpinnerPageState createState() =>
      _AutocompleteSpinnerPageState();
}

class _AutocompleteSpinnerPageState extends State<AutocompleteSpinnerPage> {
  // Data untuk Autocomplete (Daftar Game)
  final List<String> _gameOptions = [
    'Mobile Legends',
    'Free Fire',
    'PUBG Mobile',
    'Valorant',
    'Genshin Impact',
    'Point Blank',
    'Call of Duty Mobile',
  ];

  // Data untuk Spinner/Dropdown (Daftar Region)
  final List<String> _regions = [
    'Indonesia',
    'Singapore',
    'Malaysia',
    'Japan',
    'Global',
  ];
  String? _selectedRegion;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Materi Autocomplete & Spinner"),
        backgroundColor: Colors.purple,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // BAGIAN AUTOCOMPLETE
            const Text(
              "Cari Produk Game (Autocomplete)",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Autocomplete<String>(
              optionsBuilder: (TextEditingValue textEditingValue) {
                if (textEditingValue.text == '') {
                  return const Iterable<String>.empty();
                }
                return _gameOptions.where((String option) {
                  return option.toLowerCase().contains(
                    textEditingValue.text.toLowerCase(),
                  );
                });
              },
              onSelected: (String selection) {
                debugPrint('Anda memilih $selection');
              },
              fieldViewBuilder:
                  (context, controller, focusNode, onFieldSubmitted) {
                    return TextField(
                      controller: controller,
                      focusNode: focusNode,
                      decoration: InputDecoration(
                        hintText: "Ketik nama game...",
                        prefixIcon: const Icon(Icons.search),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    );
                  },
            ),

            const SizedBox(height: 32),

            // BAGIAN SPINNER / DROPDOWN
            const Text(
              "Pilih Server/Region (Spinner)",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(12),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: _selectedRegion,
                  isExpanded: true,
                  hint: const Text("Pilih Region"),
                  items: _regions.map((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value),
                    );
                  }).toList(),
                  onChanged: (String? newValue) {
                    setState(() {
                      _selectedRegion = newValue;
                    });
                  },
                ),
              ),
            ),

            const SizedBox(height: 40),

            // TOMBOL LANJUT
            Center(
              child: ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.shopping_cart),
                label: const Text("LANJUT KE PEMBAYARAN"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.purple,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 32,
                    vertical: 16,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
