import 'package:flutter/material.dart';
import '../../repositories/barang_repo.dart';
import '../../models/barang.dart';
import '../../utils/format.dart';
import '../../services/state.dart';
import 'package:provider/provider.dart';

class BarangListPage extends StatefulWidget { const BarangListPage({super.key}); @override State<BarangListPage> createState() => _BarangListPageState(); }

class _BarangListPageState extends State<BarangListPage> {
  final repo = BarangRepo(); String? q;
  @override Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Barang Sembako')),
      body: Column(children: [
        Padding(padding: const EdgeInsets.all(8), child: TextField(decoration: const InputDecoration(prefixIcon: Icon(Icons.search), hintText: 'Cari'), onChanged: (v){ setState(()=>q=v); })),
        Expanded(child: FutureBuilder(future: repo.all(q: q, griyaId: context.watch<AppState>().griyaId), builder: (_, s){
          if (!s.hasData) return const Center(child: CircularProgressIndicator());
          final items = s.data as List<Barang>;
          return ListView.builder(itemCount: items.length, itemBuilder: (_, i){
            final b = items[i]; final warn = b.stok <= b.stokMin;
            return ListTile(
              title: Text(b.nama), subtitle: Text('Stok ${b.stok} • Harga ${rupiah(b.hargaJual)}'),
              leading: Icon(warn ? Icons.warning_amber : Icons.inventory_2),
              trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                IconButton(icon: const Icon(Icons.edit), onPressed: ()=>_form(b: b)),
                IconButton(icon: const Icon(Icons.delete), onPressed: () async { await repo.delete(b.id!); setState((){}); }),
              ]),
            );
          });
        })),
      ]),
      floatingActionButton: FloatingActionButton.extended(onPressed: ()=>_form(), icon: const Icon(Icons.add), label: const Text('Tambah')),
    );
  }

  Future<void> _form({Barang? b}) async {
    final namaC = TextEditingController(text: b?.nama);
    final stokC = TextEditingController(text: b?.stok.toString() ?? '0');
    final hmC = TextEditingController(text: b?.hargaModal.toString() ?? '0');
    final hjC = TextEditingController(text: b?.hargaJual.toString() ?? '0');
    final minC = TextEditingController(text: b?.stokMin.toString() ?? '5');
    final ok = await showDialog<bool>(context: context, builder: (_)=>AlertDialog(
      title: Text(b == null ? 'Tambah Barang' : 'Ubah Barang'),
      content: SizedBox(width: 360, child: Column(mainAxisSize: MainAxisSize.min, children: [
        TextField(controller: namaC, decoration: const InputDecoration(labelText: 'Nama')),
        TextField(controller: stokC, decoration: const InputDecoration(labelText: 'Stok'), keyboardType: TextInputType.number),
        TextField(controller: hmC, decoration: const InputDecoration(labelText: 'Harga Modal'), keyboardType: TextInputType.number),
        TextField(controller: hjC, decoration: const InputDecoration(labelText: 'Harga Jual'), keyboardType: TextInputType.number),
        TextField(controller: minC, decoration: const InputDecoration(labelText: 'Stok Minimum'), keyboardType: TextInputType.number),
      ])),
      actions: [TextButton(onPressed: ()=>Navigator.pop(context,false), child: const Text('Batal')), FilledButton(onPressed: ()=>Navigator.pop(context,true), child: const Text('Simpan'))],
    ));
    if (ok == true) {
      final data = Barang(
        id: b?.id, nama: namaC.text, griyaId: context.read<AppState>().griyaId ?? 1,
        stok: int.tryParse(stokC.text) ?? 0, hargaModal: int.tryParse(hmC.text) ?? 0, hargaJual: int.tryParse(hjC.text) ?? 0, stokMin: int.tryParse(minC.text) ?? 5
      );
      if (b == null) { await repo.insert(data); } else { await repo.update(data); }
      if (mounted) setState((){});
    }
  }
}
