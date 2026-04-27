import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    const darkChocolate = Color(0xFF3E2723);
    const softCream = Color(0xFFFDF5E6);

    return Scaffold(
      backgroundColor: softCream, // Samakan dengan profil
      appBar: AppBar(
        title: const Text('Tentang Saya'),
        backgroundColor: darkChocolate,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Pendidikan", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: darkChocolate)),
            const Divider(color: darkChocolate),
            
            // Box Pendidikan menggunakan Card Putih
            _buildAboutCard(
              _buildInfoRow("2024 - Sekarang", "Politeknik Elektronika Negeri Surabaya", "D3 Teknik Informatika")
            ),
            _buildAboutCard(
              _buildInfoRow("2021 - 2024", "SMA Negeri 1 Lamongan", "MPLB")
            ),
            
            const SizedBox(height: 30),
            
            const Text("Keahlian", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: darkChocolate)),
            const Divider(color: darkChocolate),
            const SizedBox(height: 15),
            
            // Jarak antar keahlian diperluas
            Wrap(
              spacing: 15, 
              runSpacing: 15, 
              children: [
                _buildChip("Flutter"),
                _buildChip("Dart"),
                _buildChip("Laravel"),
                _buildChip("UI/UX Design"),
                _buildChip("MySQL"),
              ],
            ),
            
            const SizedBox(height: 35),
            
            const Text("Proyek Aktif", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: darkChocolate)),
            const Divider(color: darkChocolate),
            
            // Box Proyek menggunakan Card Putih
            _buildAboutCard(
              _buildProjectTile("LAkost", "Aplikasi pencarian kos di daerah Lamongan.")
            ),
            _buildAboutCard(
              _buildProjectTile("FocusFlow", "Aplikasi manajemen waktu untuk mahasiswa.")
            ),
          ],
        ),
      ),
    );
  }

  // Widget helper untuk membuat box putih yang konsisten
  Widget _buildAboutCard(Widget child) {
    return Card(
      elevation: 2,
      color: Colors.white, // Box putih agar sama dengan profil
      margin: const EdgeInsets.only(top: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: child,
      ),
    );
  }

  Widget _buildInfoRow(String year, String place, String desc) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(year, style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF795548))),
        Text(place, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        Text(desc, style: const TextStyle(color: Colors.grey)),
      ],
    );
  }

  Widget _buildChip(String label) {
    return Chip(
      label: Text(label, style: const TextStyle(color: Color(0xFF3E2723), fontWeight: FontWeight.w500)),
      backgroundColor: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      side: const BorderSide(color: Color(0xFF795548)),
    );
  }

  Widget _buildProjectTile(String title, String desc) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF3E2723))),
      subtitle: Text(desc),
      leading: const Icon(Icons.code, color: Color(0xFF795548)),
    );
  }
}