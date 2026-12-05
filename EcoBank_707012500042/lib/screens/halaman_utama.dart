import 'package:flutter/material.dart';

import '../models/bandung_ecobank.dart';
import '../widgets/tab_formulir.dart';
import '../widgets/tab_riwayat.dart';
import '../widgets/tentang_page.dart';

class HalamanUtama extends StatefulWidget {
  const HalamanUtama({super.key});

  @override
  State<HalamanUtama> createState() => _HalamanUtamaState();
}

class _HalamanUtamaState extends State<HalamanUtama> {
  int _currentIndex = 0;
  final TextEditingController _namaController = TextEditingController();
  String? _setoranDipilih;
  DateTime? _tanggalTarif;
  final List<BandungEcoBank> _daftarTarif = [];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;

      final scenario = Uri.base.queryParameters['scenario'];
      if (scenario == 'sheet') {
        _bukaPilihanSetoran();
      } else if (scenario == 'picker') {
        _pilihTanggalTarif();
      } else if (scenario == 'dialog') {
        _tampilkanDialogKonfirmasi(
          'Botol Plastik PET',
          '4000/kg',
          'PLastik',
        );
      } else if (scenario == 'snack_bar') {
        final booking = BandungEcoBank(
          nomorTiket: 'ECO-001',
          jenis: 'Botol Plastik PET',
          harga: '4000/kg',
          kategori: 'Plastik',
          tanggalTarif: DateTime(2026, 11, 24),
          isAktif: true,
        );
        _daftarTarif.insert(0, booking);
        _currentIndex = 1;
        setState(() {});
        _tampilkanSnackBarSukses(booking);
      } else if (scenario == 'riwayat_list') {
        _daftarTarif.add(
          BandungEcoBank(
            nomorTiket: 'ECO-001',
            jenis: 'Botol Plastik PET',
            harga: '4.000/kg',
            kategori: 'Plastik',
            tanggalTarif: DateTime(2026, 11, 24),
            isAktif: true,
          ),
        );
        _daftarTarif.add(
          BandungEcoBank(
            nomorTiket: 'ECO-002',
            jenis: 'Kardus Bekas',
            harga: '2.500/kg',
            kategori: 'Kertas',
            tanggalTarif: DateTime(2026, 11, 24),
            isAktif: false,
          ),
        );
        _currentIndex = 1;
        setState(() {});
      } else if (scenario == 'batal_dialog') {
        final booking = BandungEcoBank(
          nomorTiket: 'ECO-001',
          jenis: 'Botol Plastik PET',
          harga: '4.000/kg',
          kategori: 'Plastik',
          tanggalTarif: DateTime(2026, 11, 24),
          isAktif: true,
        );
        _daftarTarif.insert(0, booking);
        _currentIndex = 1;
        setState(() {});
        _konfirmasiBatalBooking(booking);
      }
    });
  }

  @override
  void dispose() {
    _namaController.dispose();
    super.dispose();
  }

  String _formatTanggal(DateTime tanggal) {
    return '${tanggal.day.toString().padLeft(2, '0')}/'
        '${tanggal.month.toString().padLeft(2, '0')}/${tanggal.year}';
  }

  String _buatNomorTiket() {
    final urutan = _daftarTarif.length + 1;
    final nomorUrut = urutan.toString().padLeft(3, '0');
    // [GANTI] Prefix nomor tiket sesuai soal (mis. HTL-, KLN-, TRX-).
    return 'ECO-$nomorUrut';
  }

  // 1. ModalBottomSheet pemilihan setoran dengan drag handle.
  Future<void> _bukaPilihanSetoran() async {
    // [GANTI] Daftar pilihan — sesuaikan dengan studi kasus baru.
    final daftarTarif = [
      {
        'jenis': 'Botol Plastik PET',
        'harga': 'Rp 4.000 / kg',
        'kategori': 'Plastik',
        'icon': Icons.adb,
      },
      {
        'jenis': 'Kardus Bekas',
        'harga': 'Rp 2.500 / kg',
        'kategori': 'Kertas',
        'icon': Icons.sports_bar,
      },
      {
        'jenis': 'Kaleng Bekas',
        'harga': 'Rp 5.000 / kg',
        'kategori': 'Besi',
        'icon': Icons.travel_explore_outlined,
      },
      {
        'jenis': 'Kertas Bekas',
        'tarif': 'Rp 2.000 / kg',
        'lokasi': 'Kertas',
        'icon': Icons.wallet_travel,
      },
      {
        'jenis': 'Karet Ban',
        'harga': 'Rp 6.500 / kg',
        'kategori': 'Karet',
        'icon': Icons.track_changes_sharp,
      },
    ];

    final pilihan = await showModalBottomSheet<String>(
      context: context,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return SafeArea(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Center(
                  child: Text(
                    'Pilih Jenis Sampah',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1E3A8A),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                const Center(
                  child: Text(
                    'Pilih Jenis Sampah yang ingin di setor',
                    style: TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ),
                const SizedBox(height: 12),
                const Divider(),
                Flexible(
                  child: ListView.separated(
                    shrinkWrap: true,
                    itemCount: daftarTarif.length,
                    separatorBuilder: (context, index) =>
                        const Divider(height: 1),
                    itemBuilder: (context, index) {
                      final item = daftarTarif[index];
                      return ListTile(
                        leading: CircleAvatar(
                          backgroundColor:
                              const Color(0xFF1E3A8A).withValues(alpha: 0.1),
                          child: Icon(
                            item['icon'] as IconData,
                            color: const Color(0xFF1E3A8A),
                          ),
                        ),
                        title: Text(
                          item['nama'] as String,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Text(
                          '${item['kategori']} • ${item['harga']}',
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontSize: 12),
                        ),
                        onTap: () {
                          Navigator.pop(context, item['jenis'] as String);
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );

    if (!mounted || pilihan == null) return;

    setState(() {
      _setoranDipilih = pilihan;
    });
  }

  // 2. DatePicker untuk memilih tanggal booking.
  Future<void> _pilihTanggalTarif() async {
    final sekarang = DateTime.now();
    final awalHariIni = DateTime(sekarang.year, sekarang.month, sekarang.day);
    final batasAkhir = awalHariIni.add(const Duration(days: 30));
    var tanggalAwal = _tanggalTarif ?? awalHariIni;
    if (tanggalAwal.isBefore(awalHariIni)) {
      tanggalAwal = awalHariIni;
    } else if (tanggalAwal.isAfter(batasAkhir)) {
      tanggalAwal = batasAkhir;
    }

    final hasilPilihan = await showDatePicker(
      context: context,
      initialDate: tanggalAwal,
      firstDate: awalHariIni,
      lastDate: batasAkhir,
      helpText: 'PILIH TANGGAL SETORAN',
      confirmText: 'PILIH',
      cancelText: 'BATAL',
    );

    if (!mounted || hasilPilihan == null) return;

    setState(() {
      _tanggalTarif = hasilPilihan;
    });
  }

  // 3. AlertDialog verifikasi data booking.
  Future<bool?> _tampilkanDialogKonfirmasi(
    String jenis,
    String setoran,
    String tanggalStr,
  ) {
    return showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          icon: const Icon(
            Icons.fact_check_outlined,
            size: 48,
            color: Color(0xFF1E3A8A),
          ),
          title: const Text(
            'Verifikasi Data Setoran',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Mohon periksa kembali rincian setoran Anda:',
                style: TextStyle(fontSize: 13),
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '• Nama: $jenis',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 4),
                    Text('• Setoran: $setoran'),
                    const SizedBox(height: 4),
                    Text('• Tanggal Booking: $tanggalStr'),
                  ],
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              child: const Text('Periksa Kembali'),
              onPressed: () {
                Navigator.pop(context, false);
              },
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1E3A8A),
                foregroundColor: Colors.white,
              ),
              child: const Text('Ya, Simpan Setoran'),
              onPressed: () {
                Navigator.pop(context, true);
              },
            ),
          ],
        );
      },
    );
  }

  // 4. SnackBar floating dengan fitur pembatalan selama 5 detik.
  void _tampilkanSnackBarSukses(BandungEcoBank booking) {
    final messenger = ScaffoldMessenger.of(context);
    messenger.clearSnackBars();

    messenger.showSnackBar(
      SnackBar(
        content: Text(
          'Booking ${booking.nomorTiket} berhasil dibuat!',
          style: const TextStyle(fontWeight: FontWeight.w500),
        ),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 5),
        action: SnackBarAction(
          label: 'BATALKAN',
          textColor: Colors.amberAccent,
          onPressed: () {
            if (!mounted) return;
            setState(() {
              booking.isAktif = false;
            });
            messenger.hideCurrentSnackBar();
          },
        ),
      ),
    );
  }

  // 5. Simpan booking ke list dan pindah otomatis ke tab riwayat.
  Future<void> _prosesPengirimanBooking() async {
    final nama = _namaController.text.trim();
    if (nama.isEmpty) {
      _tampilkanPesanValidasi('Jenis setoran wajib diisi!');
      return;
    }

    if (_setoranDipilih == null) {
      _tampilkanPesanValidasi('Silakan pilih jenis terlebih dahulu!');
      return;
    }

    if (_tanggalTarif == null) {
      _tampilkanPesanValidasi('Silakan pilih tanggal setoran terlebih dahulu!');
      return;
    }

    final tanggalStr = _formatTanggal(_tanggalTarif!);

    final disetujui = await _tampilkanDialogKonfirmasi(
      nama,
      _setoranDipilih!,
      tanggalStr,
    );

    if (!mounted || disetujui != true) return;

    const hargaSetoran = {
      'Botol Plastik PET': 'Rp 4.000 / kg',
      'Kardus Bekas': 'Rp 2.500 / kg',
      'Kaleng Bekas': 'Rp 5.000 / kg',
      'Kertas Bekas': 'Rp 2.000 / kg',
      'Karet Ban': 'Rp 6.500 / kg',
    };

    final tarifBaru = BandungEcoBank(
      nomorTiket: _buatNomorTiket(),
      jenis: nama,
      harga: hargaSetoran[_setoranDipilih!] ?? '',
      kategori: _setoranDipilih!,
      tanggalTarif: _tanggalTarif!,
    );

    setState(() {
      _daftarTarif.insert(0, tarifBaru);
      _namaController.clear();
      _setoranDipilih = null;
      _tanggalTarif = null;
      _currentIndex = 1;
    });

    _tampilkanSnackBarSukses(tarifBaru);
  }

  void _tampilkanPesanValidasi(String pesan) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(pesan),
        behavior: SnackBarBehavior.floating,
        backgroundColor: Colors.red,
      ),
    );
  }

  // 6. AlertDialog konfirmasi pembatalan booking aktif.
  Future<void> _konfirmasiBatalBooking(BandungEcoBank booking) async {
    final disetujui = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          icon: const Icon(
            Icons.warning_amber_rounded,
            size: 48,
            color: Colors.red,
          ),
          title: const Text('Batalkan Booking?'),
          content: Text(
            'Apakah Anda yakin ingin membatalkan booking dengan nomor '
            '${booking.nomorTiket} (${booking.kategori})?',
          ),
          actions: [
            TextButton(
              child: const Text('TIDAK'),
              onPressed: () {
                Navigator.pop(context, false);
              },
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              child: const Text('YA, BATALKAN'),
              onPressed: () {
                Navigator.pop(context, true);
              },
            ),
          ],
        );
      },
    );

    if (!mounted || disetujui != true) return;

    setState(() {
      booking.isAktif = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Bandung EcoBank',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        backgroundColor: const Color(0xFF1E3A8A),
        foregroundColor: Colors.white,
        elevation: 2,
      ),
      body: [
        TabFormulir(
          namaController: _namaController,
          setoranDipilih: _setoranDipilih,
          tanggalSetoran: _tanggalTarif,
          onPilihSetoran: _bukaPilihanSetoran,
          onPilihTanggal: _pilihTanggalTarif,
          onSubmit: _prosesPengirimanBooking,
        ),
        TabRiwayat(
          daftarTarif: _daftarTarif,
          onBatalTarif: _konfirmasiBatalBooking,
        ),
        const TentangPage(),
      ][_currentIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.edit_note_outlined),
            selectedIcon: Icon(Icons.edit_note),
            label: 'Tarif',
          ),
          NavigationDestination(
            icon: Icon(Icons.history_outlined),
            selectedIcon: Icon(Icons.history),
            label: 'Setoran',
          ),
          NavigationDestination(
            icon: Icon(Icons.info_outline),
            selectedIcon: Icon(Icons.info),
            label: 'Beranda',
          ),
        ],
      ),
    );
  }
}
