import 'package:flutter/material.dart';
import '../../repositories/penjualan_repo.dart';
import '../../repositories/barang_repo.dart';
import '../../models/penjualan.dart';
import '../../models/barang.dart';
import '../../utils/format.dart';
import '../../services/state.dart';
import '../../services/export.dart';
import 'package:provider/provider.dart';

class PenjualanListPage extends StatefulWidget { const PenjualanListPage({super.key}); @override State<PenjualanListPage> createState() => _PenjualanListPageState(); }

class _PenjualanListPageState extends State<PenjualanListPage> {
  final repo = PenjualanRepo();
  @override Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Penjualan'), actions: [
        IconButton(onPressed: () async {
          final items = await repo.all(griyaId: context.read<AppState>().griyaId);
          final rows = <List<String>>[];
          rows.add(['ID','BarangID','Qty','Total','Tanggal','GriyaID']);
          for (final p in items) { rows.add(['${p.id}','${p.barangId}','${p.qty}','${p.total}','${p.tanggal.toIso8601String()}','${p.griyaId}']); }
          final path = await exportCsv('penjualan.csv', rows);
          if (context.mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Diekspor ke: ' + path)));
        }, icon: const Icon(Icons.download))]),
      floatingActionButton: FloatingActionButton.extended(onPressed: _form, icon: const Icon(Icons.add), label: const Text('Tambah')),
      body: FutureBuilder(future: repo.all(griyaId: context.watch<AppState>().griyaId), builder: (_, s){
        if (!s.hasData) return const Center(child: CircularProgressIndicator());
        final items = s.data as List<Penjualan>;
        return ListView.builder(itemCount: items.length, itemBuilder: (_, i) {
          final p = items[i];
          return ListTile(title: Text('Transaksi #${p.id}'), subtitle: Text('${tgl(p.tanggal)} • ${rupiah(p.total)} • qty ${p.qty}'));
        });
      }),
    );
  }

  Future<void> _form() async {
    final barang = await BarangRepo().all(griyaId: context.read<AppState>().griyaId);
    int? barangId; final qtyC = TextEditingController(text: '1'); final totalC = TextEditingController();
    final ok = await showDialog<bool>(context: context, builder: (_)=>AlertDialog(
      title: const Text('Tambah Penjualan'),
      content: SizedBox(width: 360, child: Column(mainAxisSize: MainAxisSize.min, children: [
        DropdownButtonFormField<int>(items: barang.map((b)=>DropdownMenuItem(value: b.id, child: Text('${b.nama} (stok ${b.stok})'))).toList(), onChanged: (v){ barangId = v; }, decoration: const InputDecoration(labelText: 'Barang')),
        TextField(controller: qtyC, decoration: const InputDecoration(labelText: 'Qty'), keyboardType: TextInputType.number),
        TextField(controller: totalC, decoration: const InputDecoration(labelText: 'Total (Rp)'), keyboardType: TextInputType.number),
      ])),
      actions: [TextButton(onPressed: ()=>Navigator.pop(context,false), child: const Text('Batal')), FilledButton(onPressed: ()=>Navigator.pop(context,true), child: const Text('Simpan'))],
    ));
    if (ok == true && barangId != null) {
      final qty = int.tryParse(qtyC.text) ?? 1; final total = int.tryParse(totalC.text) ?? 0;
      final p = Penjualan(barangId: barangId!, griyaId: context.read<AppState>().griyaId ?? 1, qty: qty, total: total, tanggal: DateTime.now());
      await repo.insert(p); setState((){});
    }
  }
}
