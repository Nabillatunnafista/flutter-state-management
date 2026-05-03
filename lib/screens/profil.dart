import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:url_launcher/url_launcher.dart';
import '../bloc/login_bloc.dart';
import '../bloc/login_event.dart';
import '../bloc/portofolio_bloc.dart';
import '../bloc/portofolio_event.dart';
import '../bloc/portofolio_state.dart';
import '../utils/constant.dart';
import 'login_page.dart';
import 'about_page.dart';

class BiodataScreen extends StatelessWidget {
  const BiodataScreen({super.key});

  Future<void> _launchURL(String urlString) async {
    final Uri url = Uri.parse(urlString);
    try {
      // Menggunakan launchUrl direktif untuk kompatibilitas web
      await launchUrl(url, mode: LaunchMode.externalApplication);
    } catch (e) {
      debugPrint('Error membuka link: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    const darkChocolate = Color(0xFF3E2723);
    const softCream = Color(0xFFFDF5E6);

    context.read<PortofolioBloc>().add(PortofolioFetchRequested());

    return Scaffold(
      backgroundColor: softCream,
      appBar: AppBar(
        title: const Text('Profil Saya', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: darkChocolate,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: BlocBuilder<PortofolioBloc, PortofolioState>(
        builder: (context, state) {
          if (state is PortofolioLoaded) {
            final profile = state.data.profile;

            return SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  // FOTO PROFIL
                  Center(
                    child: Container(
                      width: 120,
                      height: 120,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: darkChocolate, width: 2),
                      ),
                      child: ClipOval(
                        child: profile.photoUrl.isNotEmpty
                            ? Image.network(
                                profile.photoUrl,
                                width: 120,
                                height: 120,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) => 
                                    Image.asset('assets/fista1.jpg', fit: BoxFit.cover),
                              )
                            : Image.asset('assets/fista1.jpg', fit: BoxFit.cover),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // NAMA & PANGGILAN
                  Text(
                    profile.name,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: darkChocolate),
                  ),
                  Text(
                    "(${profile.nickname})",
                    style: const TextStyle(fontSize: 16, color: Colors.brown),
                  ),
                  Text(profile.title, style: const TextStyle(fontSize: 14, color: Colors.brown)),
                  
                  const SizedBox(height: 15),

                  // BARIS IKON SOSIAL MEDIA
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Logo GitHub
                      _buildSocialButton(
                        'https://cdn-icons-png.flaticon.com/512/25/25231.png', 
                        () => _launchURL(profile.github),
                      ),
                      const SizedBox(width: 20),
                      // Logo Instagram (Sumber Baru yang Lebih Stabil)
                      _buildSocialButton(
                        'https://cdn-icons-png.flaticon.com/512/174/174855.png', 
                        () => _launchURL(profile.instagram),
                      ),
                    ],
                  ),

                  const SizedBox(height: 25),
                  _buildProfileCard(Icons.email, 'Email', profile.email),
                  _buildProfileCard(Icons.location_on, 'Lokasi', profile.location),
                  
                  const SizedBox(height: 30),
                  
                  // TOMBOL MORE ABOUT ME
                  SizedBox(
                    width: double.infinity,
                    height: 45,
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: darkChocolate),
                        foregroundColor: darkChocolate,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                      onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AboutPage())),
                      child: const Text('MORE ABOUT ME', style: TextStyle(fontWeight: FontWeight.bold)),
                    ),
                  ),
                  const SizedBox(height: 12),
                  
                  // TOMBOL LOGOUT
                  SizedBox(
                    width: double.infinity,
                    height: 45,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: darkChocolate,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                      onPressed: () {
                        context.read<LoginBloc>().add(LogoutRequested());
                        Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const LoginPage()));
                      },
                      child: const Text('LOG OUT', style: TextStyle(fontWeight: FontWeight.bold)),
                    ),
                  ),
                ],
              ),
            );
          }
          return const Center(child: CircularProgressIndicator());
        },
      ),
    );
  }

  Widget _buildSocialButton(String imageUrl, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 4, offset: const Offset(0, 2)),
          ],
        ),
        child: Image.network(
          imageUrl,
          width: 30,
          height: 30,
          fit: BoxFit.contain,
          // Jika masih gagal muat, dia akan menampilkan ikon link warna cokelat
          errorBuilder: (context, error, stackTrace) => const Icon(Icons.link, color: Color(0xFF3E2723)),
        ),
      ),
    );
  }

  Widget _buildProfileCard(IconData icon, String title, String value) {
    return Card(
      elevation: 0,
      color: Colors.white.withOpacity(0.5),
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: Colors.brown.shade100),
      ),
      child: ListTile(
        leading: Icon(icon, color: const Color(0xFF3E2723), size: 20),
        title: Text(title, style: const TextStyle(fontSize: 11, color: Colors.grey)),
        subtitle: Text(value, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Color(0xFF3E2723))),
      ),
    );
  }
}