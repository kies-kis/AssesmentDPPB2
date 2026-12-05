import 'package:flutter/material.dart';

import '../data/data_ecobank.dart';
import '../theme/app_theme.dart';

class BerandaPage extends StatelessWidget {
  final String namaPetugas;
  final bool unitBuka;
  final ValueChanged<bool> onUnitBukaChanged;
  final int jumlahKategori;
  final int jumlahSetoran;

  const BerandaPage({
    super.key,
    required this.namaPetugas,
    required this.unitBuka,
    required this.onUnitBukaChanged,
    required this.jumlahKategori,
    required this.jumlahSetoran,
  });

  String get _inisialPetugas {
    final bagian = namaPetugas
        .trim()
        .split(RegExp(r'\s+'))
        .where((e) => e.isNotEmpty)
        .toList();

    if (bagian.isEmpty) return 'P';
    if (bagian.length == 1) return bagian.first[0].toUpperCase();
    return '${bagian.first[0]}${bagian.last[0]}'.toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
      children: [
        _BannerUtama(unitBuka: unitBuka),
        const SizedBox(height: 16),

        Text(
          'Bandung EcoBank adalah bank sampah resmi Kota Bandung yang membantu '
          'warga mengubah sampah menjadi nilai ekonomi. Petugas dapat memantau '
          'tarif, mencatat setoran warga, dan mengatur status operasional unit '
          'langsung dari dashboard ini.',
          style: TextStyle(
            fontSize: 13,
            height: 1.55,
            color: Colors.grey.shade700,
          ),
        ),
        const SizedBox(height: 16),

        Row(
          children: [
            Expanded(
              child: _KartuRingkasan(
                icon: Icons.category_outlined,
                nilai: '$jumlahKategori',
                label: 'Kategori Sampah',
                warna: AppColors.primary,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _KartuRingkasan(
                icon: Icons.receipt_long_outlined,
                nilai: '$jumlahSetoran',
                label: 'Transaksi Setoran',
                warna: const Color(0xFF1565C0),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),

        Card(
          elevation: 0,
          color: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
            side: BorderSide(color: Colors.grey.shade200),
          ),
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(3),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: AppColors.primary.withValues(alpha: 0.25),
                          width: 2,
                        ),
                      ),
                      child: CircleAvatar(
                        radius: 27,
                        backgroundColor: AppColors.primary.withValues(
                          alpha: 0.12,
                        ),
                        child: Text(
                          _inisialPetugas,
                          style: const TextStyle(
                            fontSize: 19,
                            fontWeight: FontWeight.w800,
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            namaPetugas,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                              color: AppColors.textDark,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            'Petugas Operasional',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey.shade600,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withValues(alpha: 0.09),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        'Petugas',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                  ],
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 14),
                  child: Divider(height: 1),
                ),
                _BarisInfo(
                  icon: Icons.badge_outlined,
                  label: 'ID Petugas',
                  value: idPetugas,
                ),
                const SizedBox(height: 12),
                _BarisInfo(
                  icon: Icons.store_mall_directory_outlined,
                  label: 'Unit Petugas',
                  value: namaUnitPetugas,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),

        Card(
          elevation: 0,
          color: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
            side: BorderSide(color: Colors.grey.shade200),
          ),
          child: SwitchListTile.adaptive(
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 6,
            ),
            secondary: CircleAvatar(
              backgroundColor: unitBuka
                  ? AppColors.primary.withValues(alpha: 0.12)
                  : AppColors.danger.withValues(alpha: 0.1),
              child: Icon(
                unitBuka ? Icons.storefront_outlined : Icons.lock_outline,
                color: unitBuka ? AppColors.primary : AppColors.danger,
              ),
            ),
            title: const Text(
              'Status Loket',
              style: TextStyle(
                fontSize: 14.5,
                fontWeight: FontWeight.w700,
                color: AppColors.textDark,
              ),
            ),
            subtitle: Padding(
              padding: const EdgeInsets.only(top: 3),
              child: Text(
                unitBuka
                    ? 'Unit buka — siap menerima setoran warga.'
                    : 'Unit tutup — setoran sementara tidak diterima.',
                style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
              ),
            ),
            value: unitBuka,
            onChanged: onUnitBukaChanged,
          ),
        ),
      ],
    );
  }
}

class _BannerUtama extends StatelessWidget {
  final bool unitBuka;

  const _BannerUtama({required this.unitBuka});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 190,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.primaryDark,
            AppColors.secondary,
            AppColors.accent,
          ],
        ),
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.28),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            right: -34,
            bottom: -48,
            child: Container(
              width: 150,
              height: 150,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.08),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Positioned(
            left: -28,
            top: -40,
            child: Container(
              width: 110,
              height: 110,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.06),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Positioned(
            top: 14,
            right: 14,
            child: _BadgeStatus(unitBuka: unitBuka),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 26, 20, 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.eco_rounded,
                      size: 17,
                      color: Colors.white.withValues(alpha: 0.9),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      'PROGRAM BANK SAMPAH',
                      style: TextStyle(
                        fontSize: 10.5,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.1,
                        color: Colors.white.withValues(alpha: 0.8),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                const Text(
                  'Bank Sampah\nKota Bandung',
                  style: TextStyle(
                    fontSize: 26,
                    height: 1.12,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                  ),
                ),
                const Spacer(),
                Row(
                  children: [
                    Icon(
                      Icons.location_on_outlined,
                      size: 15,
                      color: Colors.white.withValues(alpha: 0.86),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      'Bandung, Jawa Barat',
                      style: TextStyle(
                        fontSize: 11.5,
                        color: Colors.white.withValues(alpha: 0.86),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _BadgeStatus extends StatelessWidget {
  final bool unitBuka;

  const _BadgeStatus({required this.unitBuka});

  @override
  Widget build(BuildContext context) {
    final warnaTeks = unitBuka ? AppColors.primary : AppColors.danger;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: unitBuka ? const Color(0xFFE8F5E9) : const Color(0xFFFFEBEE),
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.14),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(color: warnaTeks, shape: BoxShape.circle),
          ),
          const SizedBox(width: 6),
          Text(
            unitBuka ? 'Unit Buka' : 'Unit Tutup',
            style: TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w800,
              color: warnaTeks,
            ),
          ),
        ],
      ),
    );
  }
}

class _KartuRingkasan extends StatelessWidget {
  final IconData icon;
  final String nilai;
  final String label;
  final Color warna;

  const _KartuRingkasan({
    required this.icon,
    required this.nilai,
    required this.label,
    required this.warna,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(color: Colors.grey.shade200),
      ),
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(9),
              decoration: BoxDecoration(
                color: warna.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, size: 20, color: warna),
            ),
            const SizedBox(height: 12),
            Text(
              nilai,
              style: const TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.w800,
                color: AppColors.textDark,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 11.5,
                color: Colors.grey.shade600,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BarisInfo extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _BarisInfo({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 19, color: AppColors.primary),
        const SizedBox(width: 10),
        SizedBox(
          width: 92,
          child: Text(
            label,
            style: TextStyle(fontSize: 12.5, color: Colors.grey.shade600),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w700,
              color: AppColors.textDark,
            ),
          ),
        ),
      ],
    );
  }
}
