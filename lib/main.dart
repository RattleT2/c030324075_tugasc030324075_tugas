import 'package:flutter/material.dart';

// 1. FUNGSI UTAMA: Pintu masuk aplikasi
void main() {
  runApp(const MyApp());
}

// 2. WRAPPER APLIKASI: Mengatur Tema dan Navigasi Utama
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tugas Profil Mahasiswa',
      theme: ThemeData(
        useMaterial3: true,
        // Tema warna global
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        // Font kustom global (Pastikan sudah terdaftar di pubspec.yaml)
        fontFamily: 'Poppins', 
      ),
      home: const ProfilPage(),
    );
  }
}

// 3. HALAMAN PROFIL
class ProfilPage extends StatelessWidget {
  const ProfilPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Definisi warna tema kustom
    final Color primaryColor = Colors.indigo.shade800;
    final Color accentColor = Colors.amber.shade700;

    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text(
          'Profil Mahasiswa',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // ANIMASI: Foto Profil
            TweenAnimationBuilder(
              tween: Tween<double>(begin: 0, end: 1),
              duration: const Duration(milliseconds: 800),
              builder: (context, double value, child) {
                return Opacity(
                  opacity: value,
                  child: Transform.scale(
                    scale: value,
                    child: child,
                  ),
                );
              },
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: accentColor, width: 4),
                ),
                child: const CircleAvatar(
                  radius: 70,
                  // Pastikan path assets/images/profile_mario.png benar
                  backgroundImage: AssetImage('assets/images/profile_mario.png'),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // NAMA DAN NIM
            const Text(
              'Mario Pratama',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
              ),
            ),
            Text(
              'C030324075',
              style: TextStyle(
                fontSize: 18,
                color: primaryColor,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 10),

            // BIO
            const Text(
              'Technical Informatics Student @ Poliban\nGame Dev Enthusiast | Cybersecurity Learner',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                fontStyle: FontStyle.italic,
                color: Colors.black54,
              ),
            ),
            const SizedBox(height: 30),

            // INFO CARDS
            _buildInfoCard(
              icon: Icons.email_rounded,
              title: 'Email',
              value: 'mario.pratama@student.poliban.ac.id',
              iconColor: primaryColor,
            ),
            _buildInfoCard(
              icon: Icons.phone_android_rounded,
              title: 'Nomor Telepon',
              value: '+62 8XX-XXXX-XXXX',
              iconColor: primaryColor,
            ),
            _buildInfoCard(
              icon: Icons.location_on_rounded,
              title: 'Lokasi',
              value: 'Banjarmasin, Kalimantan Selatan',
              iconColor: primaryColor,
            ),
            _buildInfoCard(
              icon: Icons.code_rounded,
              title: 'GitHub',
              value: 'https://github.com/RattleT2',
              iconColor: primaryColor,
            ),
            
            const SizedBox(height: 30),

            // TOMBOL
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.edit, color: Colors.white),
                    label: const Text('Edit Profil'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryColor,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.share_rounded),
                    label: const Text('Bagikan'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: primaryColor,
                      side: BorderSide(color: primaryColor, width: 2),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Helper method untuk membangun Info Card
  Widget _buildInfoCard({
    required IconData icon,
    required String title,
    required String value,
    required Color iconColor,
  }) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 15),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            // Perbaikan: Gunakan withAlpha atau withValues karena withOpacity sering deprecated
            color: iconColor.withAlpha(25), 
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: iconColor),
        ),
        title: Text(
          title,
          style: const TextStyle(fontSize: 12, color: Colors.grey, fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          value,
          style: const TextStyle(fontSize: 15, color: Colors.black87, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}