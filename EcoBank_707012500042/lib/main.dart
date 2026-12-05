import 'package:flutter/material.dart';

import 'screens/halaman_utama.dart';

// [ADAPTASI] Ganti identitas aplikasi di file ini:
// - nama class & runApp (BandungSportZoneApp)
// - MaterialApp.title
// - seedColor / primary / scaffoldBackgroundColor
// Detail lengkap: lihat PANDUAN_ADAPTASI.md
void main() {
  runApp(const BandungSportZoneApp());
}

class BandungSportZoneApp extends StatelessWidget {
  const BandungSportZoneApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // [GANTI] Nama aplikasi.
      title: 'Bandung EcoBank',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1E3A8A),
          primary: const Color(0xFF1E3A8A),
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF8FAFC),
        appBarTheme: const AppBarTheme(centerTitle: false, elevation: 2),
      ),
      home: const HalamanUtama(),
    );
  }
}
