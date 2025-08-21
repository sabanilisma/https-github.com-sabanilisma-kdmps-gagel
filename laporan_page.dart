import 'package:flutter/material.dart';
import '../repositories/penjualan_repo.dart';
import '../repositories/pinjaman_repo.dart';
import '../utils/format.dart';
import '../services/state.dart';
import 'package:provider/provider.dart';

class LaporanPage extends StatelessWidget { const LaporanPage({super.key}); 
  @override Widget build(BuildContext context) {
    final penjualanRepo = PenjualanRepo();
    final pinjamanRepo = PinjamanRepo();
    return Scaffold(
      appBar: AppBar(title: const Text('Laporan Ringkas')),
      body: FutureBuilder(
        future: Future.wait([
          penjualanRepo.all(griyaId: context.watch<AppState>().griyaId),
          pinjamanRepo.all(lunas: false, griyaId: context.watch<AppState>().griyaId)
        ]),
        builder: (_, s) {
          if (!s.hasData) return const Center(child: CircularProgressIndicator());
          final penjualan = s.data![0] as List; final piutang = s.data![1] as List;
          final omzet = penjualan.fold<int>(0, (a, e) => a + (e.total as int));
          final sisa = piutang.fold<int>(0, (a, e) => a + (e.sisa as int));
          return ListView(padding: const EdgeInsets.all(16), children: [
            Card(child: ListTile(title: const Text('Omzet Penjualan'), subtitle: const Text('Total nilai transaksi'), trailing: Text(rupiah(omzet)))),
            Card(child: ListTile(title: const Text('Sisa Piutang Pinjaman'), subtitle: const Text('Total sisa pokok berjalan'), trailing: Text(rupiah(sisa)))),
          ]);
        },
      ),
    );
  }
}
