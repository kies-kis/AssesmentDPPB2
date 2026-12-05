import 'package:flutter/material.dart';

import '../models/bandung_ecobank.dart';

// [ADAPTASI] UI RIWAYAT — ganti teks empty state, status, dan label tombol.
// Field yang ditampilkan harus cocok dengan model baru.
// Teks yang biasanya diganti: "Belum Ada Booking", "Terkonfirmasi",
// "Dibatalkan", "Tanggal Booking:", "Batalkan Booking".
class TabRiwayat extends StatelessWidget {
  final List<BandungEcoBank> daftarTarif;
  final void Function(BandungEcoBank) onBatalTarif;

  const TabRiwayat({
    super.key,
    required this.daftarTarif,
    required this.onBatalTarif,
  });

  @override
  Widget build(BuildContext context) {
    if (daftarTarif.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.assignment_outlined,
              size: 72,
              color: Colors.grey.shade400,
            ),
            const SizedBox(height: 14),
            Text(
              'Belum Ada Setoran',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.grey.shade700,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'Silakan isi formulir setoran untuk memilih jenis sampah.',
              style: TextStyle(fontSize: 13, color: Colors.grey.shade500),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: daftarTarif.length,
      itemBuilder: (context, index) {
        final booking = daftarTarif[index];
        final tanggalStr =
            '${booking.tanggalTarif.day.toString().padLeft(2, '0')}/'
            '${booking.tanggalTarif.month.toString().padLeft(2, '0')}/'
            '${booking.tanggalTarif.year}';

        return Card(
          elevation: 2,
          margin: const EdgeInsets.only(bottom: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: BorderSide(
              color: booking.isAktif
                  ? const Color(0xFF1E3A8A).withValues(alpha: 0.25)
                  : Colors.red.shade200,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFF1E3A8A),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              booking.nomorTiket,
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 13,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              booking.jenis,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: booking.isAktif
                            ? Colors.green.shade50
                            : Colors.red.shade50,
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(
                          color: booking.isAktif
                              ? Colors.green.shade400
                              : Colors.red.shade400,
                        ),
                      ),
                      child: Text(
                        booking.isAktif ? 'Terkonfirmasi' : 'Dibatalkan',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: booking.isAktif
                              ? Colors.green.shade800
                              : Colors.red.shade800,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(
                      Icons.person_outline,
                      size: 16,
                      color: Color(0xFF1E3A8A),
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        booking.jenis,
                        style: const TextStyle(
                          fontSize: 13,
                          color: Colors.black87,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Icon(
                      Icons.event_note,
                      size: 16,
                      color: Colors.grey.shade600,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      'Tanggal Booking: $tanggalStr',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey.shade700,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                const Divider(height: 1),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    if (booking.isAktif)
                      OutlinedButton.icon(
                        icon: const Icon(Icons.cancel_outlined, size: 16),
                        label: const Text('Batalkan Booking'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.red.shade700,
                          side: BorderSide(color: Colors.red.shade400),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        onPressed: () {
                          onBatalTarif(booking);
                        },
                      )
                    else
                      Text(
                        'Booking ini telah dibatalkan',
                        style: TextStyle(
                          fontSize: 12,
                          fontStyle: FontStyle.italic,
                          color: Colors.grey.shade500,
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
