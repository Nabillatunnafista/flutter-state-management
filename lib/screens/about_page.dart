import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/portofolio_bloc.dart';
import '../bloc/portofolio_state.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    const darkChocolate = Color(0xFF3E2723);
    const softCream = Color(0xFFFDF5E6);

    return Scaffold(
      backgroundColor: softCream,
      appBar: AppBar(
        title: const Text('Tentang Saya'),
        backgroundColor: darkChocolate,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: BlocBuilder<PortofolioBloc, PortofolioState>(
        builder: (context, state) {
          if (state is PortofolioLoaded) {
            final data = state.data;

            return SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Deskripsi Diri dari Laravel Dashboard
                  _buildSectionTitle('Deskripsi Diri', darkChocolate),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.6),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      data.profile.bio, // Mengambil field "Bio" dari Laravel
                      style: const TextStyle(fontSize: 14, height: 1.6, color: darkChocolate),
                      textAlign: TextAlign.justify,
                    ),
                  ),

                  const SizedBox(height: 25),

                  _buildSectionTitle('Pendidikan', darkChocolate),
                  ...data.educations.map((edu) => _buildDataCard(edu.institution, '${edu.major} (${edu.year})')),

                  const SizedBox(height: 25),

                  _buildSectionTitle('Keahlian', darkChocolate),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: data.skills.map((skill) => Chip(
                      label: Text(skill.name, style: const TextStyle(fontSize: 12, color: darkChocolate)),
                      backgroundColor: Colors.brown.shade100,
                      side: BorderSide(color: darkChocolate.withOpacity(0.1)),
                    )).toList(),
                  ),

                  const SizedBox(height: 25),

                  _buildSectionTitle('Proyek Aktif', darkChocolate),
                  ...data.projects.map((proj) => _buildDataCard(proj.title, proj.description)),
                ],
              ),
            );
          }
          return const Center(child: CircularProgressIndicator(color: darkChocolate));
        },
      ),
    );
  }

  Widget _buildSectionTitle(String title, Color color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: color)),
        const Divider(thickness: 1.5, color: Colors.brown),
        const SizedBox(height: 8),
      ],
    );
  }

  Widget _buildDataCard(String title, String subtitle) {
    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 10),
      color: Colors.white.withOpacity(0.6),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: Colors.brown.shade50),
      ),
      child: ListTile(
        title: Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Color(0xFF3E2723))),
        subtitle: Text(subtitle, style: const TextStyle(fontSize: 12, color: Colors.black87)),
      ),
    );
  }
}