import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/login_bloc.dart';
import '../bloc/login_event.dart';
import 'login_page.dart';
import 'about_page.dart';

class BiodataScreen extends StatelessWidget {
  const BiodataScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const darkChocolate = Color(0xFF3E2723);
    const softCream = Color(0xFFFDF5E6);

    return Scaffold(
      backgroundColor: softCream, // Background Putih Tulang
      appBar: AppBar(
        title: const Text('Profil Saya', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: darkChocolate,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 65,
              backgroundImage: AssetImage('assets/fista1.jpg'),
            ),
            const SizedBox(height: 16),
            const Text('Nabillatun Nafista', 
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: darkChocolate)),
            const Text('Student @ PENS Surabaya', style: TextStyle(color: Colors.brown)),
            const SizedBox(height: 30),
            
            // Box NRP dan Email sekarang menggunakan warna putih murni agar terlihat beda
            _buildProfileCard(Icons.badge, "NRP", "3124521027"),
            _buildProfileCard(Icons.email, "Email", "nnafista@gmail.com"),
            
            const SizedBox(height: 40),
            
            SizedBox(
              width: double.infinity,
              height: 50,
              child: OutlinedButton.icon(
                icon: const Icon(Icons.person_search),
                label: const Text("MORE ABOUT ME"),
                style: OutlinedButton.styleFrom(
                  foregroundColor: darkChocolate,
                  side: const BorderSide(color: darkChocolate),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AboutPage())),
              ),
            ),
            
            const SizedBox(height: 15),
            
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.logout, color: Colors.white),
                label: const Text("LOG OUT", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: darkChocolate,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () {
                  context.read<LoginBloc>().add(LogoutRequested());
                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const LoginPage()));
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileCard(IconData icon, String title, String value) {
    return Card(
      elevation: 2, // Tambah bayangan agar box lebih terlihat
      margin: const EdgeInsets.only(bottom: 15),
      color: Colors.white, // Putih Murni agar kontras dengan background Cream
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: Icon(icon, color: const Color(0xFF795548)),
        title: Text(title, style: const TextStyle(fontSize: 12, color: Colors.grey)),
        subtitle: Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87)),
      ),
    );
  }
}