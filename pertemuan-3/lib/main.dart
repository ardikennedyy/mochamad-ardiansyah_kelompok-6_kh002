import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'widgets/app_button.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Personal Profile Card',
      theme: AppTheme.lightTheme,
      home: const ProfileScreen(),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Nilai hasil perhitungan NIM (d = 7)
    const double paddingCard = 23;
    const double roundedCard = 15;
    const double tinggiTombol = 47;
    const double roundedTombol = 11;
    const double ukuranAvatar = 54; // Diameter avatar = 54 px (radius = 27)
    const double jarakNamaNim = 15;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profil Mahasiswa'),
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Card(
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(roundedCard),
            ),
            child: Padding(
              padding: const EdgeInsets.all(paddingCard),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // 1. Foto profil / Avatar (Ukuran: 54px)
                  const CircleAvatar(
                    radius: ukuranAvatar / 2,
                    child: Icon(Icons.person, size: 30),
                  ),

                  const SizedBox(height: 16),

                  // 2. Nama Lengkap (Text biasa tanpa style)
                  const Text('Mochamad Ardiansyah'),

                  // Jarak antara Nama dan NIM berdasarkan rumus (15 px)
                  const SizedBox(height: jarakNamaNim),

                  // 3. NIM (Text biasa tanpa style)
                  const Text('NIM: 20240801097'),

                  const SizedBox(height: 8),

                  // 4. Program Studi (Text biasa tanpa style)
                  const Text('Program Studi: Teknik Informatika'),

                  const SizedBox(height: 12),

                  // 5. Deskripsi Singkat (Text biasa tanpa style)
                  const Text(
                    'Mahasiswa Teknik Informatika yang tertarik pada pengembangan aplikasi mobile, antarmuka pengguna, dan teknologi perangkat lunak.',
                    textAlign: TextAlign.center,
                  ),

                  const SizedBox(height: 20),

                  // 6. Tombol Reusable Component ke GitHub
                  const AppButton(
                    label: 'Kunjungi GitHub Saya',
                    icon: Icons.code,
                    url: 'https://github.com/ardikennedyy',
                    height: tinggiTombol,
                    borderRadius: roundedTombol,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
