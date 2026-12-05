import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../data/data_ecobank.dart';
import '../models/setoran.dart';
import '../models/tarif_sampah.dart';
import '../theme/app_theme.dart';

class SetoranPage extends StatefulWidget {
  final List<Setoran> daftarSetoran;
  final ValueChanged<Setoran> onTambahSetoran;
  final ValueChanged<Setoran> onHapusSetoran;

  const SetoranPage({
    super.key,
    required this.daftarSetoran,
    required this.onTambahSetoran,
    required this.onHapusSetoran,
  });

  @override
  State<SetoranPage> createState() => _SetoranPageState();
}

class _SetoranPageState extends State<SetoranPage> {
  final TextEditingController _wargaController = TextEditingController();
  final TextEditingController _beratController = TextEditingController();
  String? _jenisDipilih;

  @override
  void dispose() {
    _wargaController.dispose();
    _beratController.dispose();
    super.dispose();
  }

  TarifSampah? get _tarifTerpilih {
    for (final tarif in daftarTarif) {
      if (tarif.jenis == _jenisDipilih) return tarif;
    }
    return null;
  }

  Future<void> _pilihJenisSampah() async {
    final pilihan = await showModalBottomSheet<String>(
      context: context,
      showDragHandle: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Pilih Jenis Sampah',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                    color: AppColors.textDark,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Tarif otomatis mengikuti kategori yang dipilih.',
                  style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                ),
                const SizedBox(height: 12),
                const Divider(height: 1),
                Flexible(
                  child: ListView.separated(
                    shrinkWrap: true,
                    itemCount: daftarTarif.length,
                    separatorBuilder: (context, index) =>
                        const Divider(height: 1),
                    itemBuilder: (context, index) {
                      final tarif = daftarTarif[index];
                      return ListTile(
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 2,
                          vertical: 2,
                        ),
                        leading: CircleAvatar(
                          backgroundColor: AppColors.primary.withValues(
                            alpha: 0.1,
                          ),
                          child: Icon(
                            tarif.icon,
                            color: AppColors.primary,
                            size: 21,
                          ),
                        ),
                        title: Text(
                          tarif.jenis,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        subtitle: Text(
                          '${tarif.kategori} • ${tarif.harga}',
                          style: const TextStyle(fontSize: 11.5),
                        ),
                        trailing: const Icon(
                          Icons.chevron_right_rounded,
                          color: AppColors.primary,
                        ),
                        onTap: () {
                          Navigator.pop(context, tarif.jenis);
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
      _jenisDipilih = pilihan;
    });
  }

  void _simpanSetoran() {
    final warga = _wargaController.text.trim();
    final berat = _beratController.text.trim();

    final setoranBaru = Setoran(
      // Kolom yang kosong otomatis diisi nilai default.
      warga: warga.isEmpty ? 'Warga Umum' : warga,
      jenis: _jenisDipilih ?? daftarTarif.first.jenis,
      beratKg: berat.isEmpty ? '0' : berat,
    );

    widget.onTambahSetoran(setoranBaru);

    _wargaController.clear();
    _beratController.clear();
    FocusScope.of(context).unfocus();
    setState(() {
      _jenisDipilih = null;
    });

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('Setoran ${setoranBaru.warga} berhasil disimpan.'),
          backgroundColor: AppColors.primary,
        ),
      );
  }

  Future<void> _konfirmasiHapus(Setoran setoran) async {
    final hapus = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          icon: const Icon(
            Icons.delete_forever_outlined,
            size: 44,
            color: AppColors.danger,
          ),
          title: const Text(
            'Hapus Setoran?',
            style: TextStyle(fontWeight: FontWeight.w800),
          ),
          content: Text(
            'Setoran dari ${setoran.warga} (${setoran.jenis} • '
            '${setoran.beratKg} kg) akan dihapus dari daftar. '
            'Tindakan ini tidak dapat dibatalkan.',
            style: const TextStyle(height: 1.45),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context, false);
              },
              child: const Text('Batal'),
            ),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.danger,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                Navigator.pop(context, true);
              },
              child: const Text('Hapus'),
            ),
          ],
        );
      },
    );

    if (!mounted || hapus != true) return;

    widget.onHapusSetoran(setoran);

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('Setoran ${setoran.warga} telah dihapus.'),
          backgroundColor: AppColors.danger,
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
      children: [
        _buildFormTambahSetoran(),
        const SizedBox(height: 20),
        Row(
          children: [
            const Text(
              'Daftar Setoran',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: AppColors.textDark,
              ),
            ),
            const Spacer(),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.09),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                '${widget.daftarSetoran.length} transaksi',
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: AppColors.primary,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        if (widget.daftarSetoran.isEmpty)
          _buildDaftarKosong()
        else
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: widget.daftarSetoran.length,
            separatorBuilder: (context, index) => const Divider(height: 12),
            itemBuilder: (context, index) {
              final setoran = widget.daftarSetoran[index];
              return _KartuSetoran(
                setoran: setoran,
                onHapus: () => _konfirmasiHapus(setoran),
              );
            },
          ),
      ],
    );
  }

  Widget _buildFormTambahSetoran() {
    final tarif = _tarifTerpilih;

    return Card(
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
                  padding: const EdgeInsets.all(9),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(11),
                  ),
                  child: const Icon(
                    Icons.add_shopping_cart_outlined,
                    color: AppColors.primary,
                    size: 21,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Form Tambah Setoran',
                        style: TextStyle(
                          fontSize: 15.5,
                          fontWeight: FontWeight.w800,
                          color: AppColors.textDark,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Catat setoran sampah warga ke unit.',
                        style: TextStyle(
                          fontSize: 11.5,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            const _LabelForm('Nama Warga'),
            const SizedBox(height: 7),
            TextField(
              controller: _wargaController,
              textInputAction: TextInputAction.next,
              textCapitalization: TextCapitalization.words,
              decoration: const InputDecoration(
                hintText: 'Contoh: Ibu Ratna',
                prefixIcon: Icon(
                  Icons.person_outline,
                  color: AppColors.primary,
                ),
              ),
            ),
            const SizedBox(height: 14),
            const _LabelForm('Berat Sampah (kg)'),
            const SizedBox(height: 7),
            TextField(
              controller: _beratController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              textInputAction: TextInputAction.done,
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'[0-9,.]')),
              ],
              decoration: const InputDecoration(
                hintText: 'Contoh: 3,5',
                prefixIcon: Icon(
                  Icons.scale_outlined,
                  color: AppColors.primary,
                ),
                suffixText: 'kg',
                suffixStyle: TextStyle(
                  fontWeight: FontWeight.w700,
                  color: AppColors.primary,
                ),
              ),
            ),
            const SizedBox(height: 14),
            const _LabelForm('Jenis Sampah'),
            const SizedBox(height: 7),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: _pilihJenisSampah,
                icon: Icon(
                  _jenisDipilih == null
                      ? Icons.category_outlined
                      : Icons.check_circle_outline,
                  size: 19,
                ),
                label: Text(
                  _jenisDipilih ?? 'Pilih Jenis Sampah',
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.primary,
                  backgroundColor: _jenisDipilih == null
                      ? Colors.transparent
                      : AppColors.primary.withValues(alpha: 0.05),
                  side: BorderSide(
                    color: AppColors.primary.withValues(alpha: 0.5),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
            if (tarif != null) ...[
              const SizedBox(height: 10),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: AppColors.accent.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: AppColors.accent.withValues(alpha: 0.35),
                  ),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.info_outline,
                      size: 16,
                      color: AppColors.secondary,
                    ),
                    const SizedBox(width: 7),
                    Expanded(
                      child: Text(
                        'Jenis terpilih: ${tarif.jenis}',
                        style: const TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w600,
                          color: AppColors.secondary,
                        ),
                      ),
                    ),
                    Text(
                      tarif.harga,
                      style: const TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w800,
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
            const SizedBox(height: 18),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: _simpanSetoran,
                icon: const Icon(Icons.save_outlined, size: 19),
                label: const Text(
                  'Simpan Setoran',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
                style: FilledButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 15),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDaftarKosong() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        children: [
          Icon(
            Icons.receipt_long_outlined,
            size: 44,
            color: Colors.grey.shade400,
          ),
          const SizedBox(height: 10),
          Text(
            'Belum ada setoran',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: Colors.grey.shade700,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Tambahkan setoran warga melalui form di atas.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12, color: Colors.grey.shade500),
          ),
        ],
      ),
    );
  }
}

class _LabelForm extends StatelessWidget {
  final String text;

  const _LabelForm(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 12.5,
        fontWeight: FontWeight.w700,
        color: AppColors.textDark,
      ),
    );
  }
}

class _KartuSetoran extends StatelessWidget {
  final Setoran setoran;
  final VoidCallback onHapus;

  const _KartuSetoran({required this.setoran, required this.onHapus});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      margin: EdgeInsets.zero,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
        side: BorderSide(color: Colors.grey.shade200),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        leading: CircleAvatar(
          backgroundColor: AppColors.primary.withValues(alpha: 0.1),
          child: const Icon(
            Icons.recycling_rounded,
            color: AppColors.primary,
            size: 21,
          ),
        ),
        title: Text(
          setoran.warga,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w800,
            color: AppColors.textDark,
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Text(
            '${setoran.jenis} • ${setoran.beratKg} kg',
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(fontSize: 11.5, color: Colors.grey.shade600),
          ),
        ),
        trailing: IconButton(
          tooltip: 'Hapus setoran',
          onPressed: onHapus,
          icon: const Icon(
            Icons.delete_outline_rounded,
            color: AppColors.danger,
          ),
        ),
      ),
    );
  }
}
