import 'package:flutter/material.dart';
import '../../repositories/pinjaman_repo.dart';
import '../../repositories/anggota_repo.dart';
import '../../models/pinjaman.dart';
import '../../models/pembayaran.dart';
import '../../models/anggota.dart';
import '../../utils/format.dart';
import '../../services/state.dart';
import '../../services/export.dart';
import 'package:provider/provider.dart';

class PinjamanListPage extends StatefulWidget { const PinjamanListPage({super.key}); @override State<PinjamanListPage> createState() => _PinjamanListPageState(); }

class _PinjamanListPageState extends State<PinjamanListPage> {
  final repo = PinjamanRepo(); bool? filterLunas;
  @override Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pinjaman'), actions: [
        IconButton(onPressed: () async {
          final items = await repo.all(griyaId: context.read<AppState>().griyaId);
          final rows = <List<String>>[];
          rows.add(['ID','AnggotaID','Pokok','Bunga','Tenor','Tanggal','Sisa','Lunas','GriyaID']);
          for (final p in items) { rows.add(['${p.id}','${p.anggotaId}','${p.pokok}','${p.bunga}','${p.tenorBulan}','${p.tanggal.toIso8601String()}','${p.sisa}','${p.lunas}','${p.griyaId}']); }
          final path = await exportCsv('pinjaman.csv', rows);
          if (context.mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Diekspor ke: ' + path)));
        }, icon: const Icon(Icons.download))]),
      body: Column(children: [
        Row(children: [
          const SizedBox(width: 8),
          const Text('Filter:'), const SizedBox(width: 8),
          DropdownButton<bool?>(
            value: filterLunas,
            items: const [
              DropdownMenuItem(value: null, child: Text('Semua')),
              DropdownMenuItem(value: false, child: Text('Belum Lunas')),
              DropdownMenuItem(value: true, child: Text('Lunas')),
            ],
            onChanged: (v){ setState(()=>filterLunas=v); },
          ),
          const Spacer(),
          Padding(padding: const EdgeInsets.all(8), child: FilledButton.icon(onPressed: _formPinjaman, icon: const Icon(Icons.add), label: const Text('Tambah'))),
        ]),
        Expanded(child: FutureBuilder(future: repo.all(lunas: filterLunas, griyaId: context.watch<AppState>().griyaId), builder: (_, s){
          if (!s.hasData) return const Center(child: CircularProgressIndicator());
          final items = s.data as List<Pinjaman>;
          return ListView.builder(itemCount: items.length, itemBuilder: (_, i){
            final p = items[i];
            return Card(child: ListTile(
              title: Text('Pinjaman #${p.id} • Pokok ${rupiah(p.pokok)}'),
              subtitle: Text('Sisa: ${rupiah(p.sisa)} • Tenor ${p.tenorBulan} bln • ${p.lunas ? 'Lunas' : 'Berjalan'}'),
              trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                IconButton(icon: const Icon(Icons.payment), onPressed: () => _formBayar(p)),
              ]),
            ));
          });
        }))
      ]),
    );
  }

  Future<void> _formPinjaman() async {
    final anggota = await AnggotaRepo().all();
    int? anggotaId; final pokokC = TextEditingController(); final bungaC = TextEditingController(text: '1.5'); final tenorC = TextEditingController(text: '12');
    final ok = await showDialog<bool>(context: context, builder: (_) => AlertDialog(
      title: const Text('Tambah Pinjaman'),
      content: SizedBox(width: 360, child: Column(mainAxisSize: MainAxisSize.min, children:[
        DropdownButtonFormField<int>(items: anggota.map((a)=>DropdownMenuItem(value: a.id, child: Text(a.nama))).toList(), onChanged: (v){ anggotaId = v; }, decoration: const InputDecoration(labelText: 'Anggota')),
        TextField(controller: pokokC, decoration: const InputDecoration(labelText: 'Pokok (Rp)', hintText: 'contoh 5000000'), keyboardType: TextInputType.number),
        TextField(controller: bungaC, decoration: const InputDecoration(labelText: 'Bunga (%)'), keyboardType: TextInputType.number),
        TextField(controller: tenorC, decoration: const InputDecoration(labelText: 'Tenor (bulan)'), keyboardType: TextInputType.number),
      ])),
      actions: [TextButton(onPressed: ()=>Navigator.pop(context,false), child: const Text('Batal')), FilledButton(onPressed: ()=>Navigator.pop(context,true), child: const Text('Simpan'))],
    ));
    if (ok == true && anggotaId != null) {
      final p = Pinjaman(anggotaId: anggotaId!, griyaId: context.read<AppState>().griyaId ?? 1, pokok: int.tryParse(pokokC.text) ?? 0, bunga: double.tryParse(bungaC.text) ?? 0, tenorBulan: int.tryParse(tenorC.text) ?? 0, tanggal: DateTime.now(), sisa: int.tryParse(pokokC.text) ?? 0, lunas: false);
      await repo.insert(p); setState((){});
    }
  }

  Future<void> _formBayar(Pinjaman p) async {
    final jC = TextEditingController();
    final ok = await showDialog<bool>(context: context, builder: (_)=>AlertDialog(
      title: const Text('Catat Pembayaran'),
      content: SizedBox(width: 300, child: TextField(controller: jC, decoration: const InputDecoration(labelText: 'Jumlah (Rp)'), keyboardType: TextInputType.number)),
      actions: [TextButton(onPressed: ()=>Navigator.pop(context,false), child: const Text('Batal')), FilledButton(onPressed: ()=>Navigator.pop(context,true), child: const Text('Simpan'))],
    ));
    if (ok == true) {
      final b = Pembayaran(pinjamanId: p.id!, jumlah: int.tryParse(jC.text) ?? 0, tanggal: DateTime.now());
      await repo.bayar(b); setState((){});
    }
  }
}
