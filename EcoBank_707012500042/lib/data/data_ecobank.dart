import 'package:flutter/material.dart';

import '../models/tarif_sampah.dart';

const String idPetugas = '707012500042';
const String namaUnitPetugas = 'Unit Bank Sampah Kota Bandung';

/// Data dummy kategori sampah beserta tarif per kilogram.
const List<TarifSampah> daftarTarif = [
  TarifSampah(
    jenis: 'Botol Plastik PET',
    kategori: 'Plastik',
    harga: 'Rp4.000/kg',
    icon: Icons.local_drink_outlined,
  ),
  TarifSampah(
    jenis: 'Kardus Bekas',
    kategori: 'Kertas',
    harga: 'Rp2.500/kg',
    icon: Icons.inventory_2_outlined,
  ),
  TarifSampah(
    jenis: 'Kaleng Aluminium',
    kategori: 'Logam',
    harga: 'Rp5.000/kg',
    icon: Icons.hardware_outlined,
  ),
  TarifSampah(
    jenis: 'Kertas HVS Bekas',
    kategori: 'Kertas',
    harga: 'Rp2.000/kg',
    icon: Icons.description_outlined,
  ),
  TarifSampah(
    jenis: 'Botol Kaca',
    kategori: 'Kaca',
    harga: 'Rp3.500/kg',
    icon: Icons.wine_bar_outlined,
  ),
  TarifSampah(
    jenis: 'Ban Dalam Bekas',
    kategori: 'Karet',
    harga: 'Rp1.500/kg',
    icon: Icons.trip_origin,
  ),
];
