// [ADAPTASI] MODEL DATA — sesuaikan dengan studi kasus soal.
// Rename class & field dengan F2 (bukan Find & Replace), lalu ikuti error
// compiler ke seluruh pemanggil. Field sekarang: nomorTiket, nama, fasilitas,
// tanggalBooking, isAktif.
class BandungEcoBank {
  final String nomorTiket;
  final String jenis;
  final String harga;
  final String kategori;
  final DateTime tanggalTarif;
  bool isAktif;

  BandungEcoBank({
    required this.nomorTiket,
    required this.jenis,
    required this.harga,
    required this.kategori,
    required this.tanggalTarif,
    this.isAktif = true,
  });

}
