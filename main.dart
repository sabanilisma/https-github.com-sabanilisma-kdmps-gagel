import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'screens/dashboard.dart';
import 'screens/login.dart';
import 'screens/anggota_page.dart';
import 'screens/simpan_pinjam/pinjaman_list.dart';
import 'screens/sembako/barang_list.dart';
import 'screens/sembako/penjualan_list.dart';
import 'screens/laporan_page.dart';
import 'screens/griya_page.dart';
import 'services/state.dart';

void main() { runApp(const KoperasiApp()); }

class KoperasiApp extends StatelessWidget {
  const KoperasiApp({super.key});
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => AppState(),
      child: MaterialApp(
        title: 'KDMPS Gagel',
        theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.red),
        initialRoute: '/login',
        routes: {
          '/login': (_) => const LoginPage(),
          '/': (_) => const DashboardPage(),
          '/anggota': (_) => const AnggotaPage(),
          '/pinjaman': (_) => const PinjamanListPage(),
          '/barang': (_) => const BarangListPage(),
          '/penjualan': (_) => const PenjualanListPage(),
          '/laporan': (_) => const LaporanPage(),
          '/griya': (_) => const GriyaPage(),
        },
      ),
    );
  }
}
