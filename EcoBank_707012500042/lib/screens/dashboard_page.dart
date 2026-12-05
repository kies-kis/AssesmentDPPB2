import 'package:flutter/material.dart';

import '../data/data_ecobank.dart';
import '../models/setoran.dart';
import 'beranda_page.dart';
import 'setoran_page.dart';
import 'tarif_page.dart';

class DashboardPage extends StatefulWidget {
  final String namaPetugas;

  const DashboardPage({super.key, required this.namaPetugas});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _currentIndex = 0;
  bool _unitBuka = true;

  final List<Setoran> _daftarSetoran = [
    const Setoran(
      warga: 'Ibu Ratna',
      jenis: 'Botol Plastik PET',
      beratKg: '3,5',
    ),
    const Setoran(warga: 'Pak Dedi', jenis: 'Kardus Bekas', beratKg: '2,0'),
  ];

  void _tambahSetoran(Setoran setoran) {
    setState(() {
      _daftarSetoran.insert(0, setoran);
    });
  }

  void _hapusSetoran(Setoran setoran) {
    setState(() {
      _daftarSetoran.remove(setoran);
    });
  }

  @override
  Widget build(BuildContext context) {
    final halaman = <Widget>[
      BerandaPage(
        namaPetugas: widget.namaPetugas,
        unitBuka: _unitBuka,
        onUnitBukaChanged: (value) {
          setState(() {
            _unitBuka = value;
          });
        },
        jumlahKategori: daftarTarif.length,
        jumlahSetoran: _daftarSetoran.length,
      ),
      const TarifPage(),
      SetoranPage(
        daftarSetoran: _daftarSetoran,
        onTambahSetoran: _tambahSetoran,
        onHapusSetoran: _hapusSetoran,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 68,
        titleSpacing: 20,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Bandung EcoBank',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.2,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              'Halo, ${widget.namaPetugas}',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w400,
                color: Colors.white.withValues(alpha: 0.82),
              ),
            ),
          ],
        ),
        actions: [
          Container(
            width: 38,
            height: 38,
            margin: const EdgeInsets.only(right: 16),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.14),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.recycling_rounded,
              size: 20,
              color: Colors.white,
            ),
          ),
        ],
      ),
      body: IndexedStack(index: _currentIndex, children: halaman),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Beranda',
          ),
          NavigationDestination(
            icon: Icon(Icons.price_change_outlined),
            selectedIcon: Icon(Icons.price_change_rounded),
            label: 'Tarif',
          ),
          NavigationDestination(
            icon: Icon(Icons.receipt_long_outlined),
            selectedIcon: Icon(Icons.receipt_long_rounded),
            label: 'Setoran',
          ),
        ],
      ),
    );
  }
}
