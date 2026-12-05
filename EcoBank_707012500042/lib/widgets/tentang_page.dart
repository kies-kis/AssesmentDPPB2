import 'package:flutter/material.dart';

// ==========================================
// SOAL 7 - HALAMAN TENTANG
// [ADAPTASI] WAJIB ganti identitas di bawah dengan data Anda sendiri:
// nama, ID/NIM, email, dan deskripsi aplikasi.
// ==========================================
class TentangPage extends StatelessWidget {
  const TentangPage({super.key});

  Widget _buildInfoTile({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF1E3A8A), size: 24),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: TextStyle(fontSize: 11, color: Colors.grey.shade700),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: Colors.grey.shade200),
          ),
          child: Column(
            children: [
              CircleAvatar(
                radius: 44,
                backgroundColor: const Color(0xFF1E3A8A)
                    .withValues(alpha: 0.08),
                child: const Icon(
                  Icons.sports,
                  size: 52,
                  color: Color(0xFF1E3A8A),
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Bandung EcoBank',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 6),
              const Text(
                'Reservasi Resmi',
                style: TextStyle(fontSize: 13, color: Color(0xFF1E3A8A)),
              ),
              const SizedBox(height: 16),
              const Text(
                'Bandung EcoBank adalah layanan setoran sampah di Kota Bandung.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.black54,
                  height: 1.5,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        _buildInfoTile(
          icon: Icons.person_outline,
          title: 'Informasi Pengguna',
          subtitle:
              // [GANTI] Identitas pengguna — wajib data Anda sendiri.
              'Nama Petugas : Mochammad Eyckies Bintang Satryaz\n'
              'ID Petugas : 707012500042\n'
              'Unit Petugas : Unit Bank Sampah Kota Bandung',
        ),
      ],
    );
  }
}
