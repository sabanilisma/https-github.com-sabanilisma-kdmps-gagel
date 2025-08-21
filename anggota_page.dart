import 'package:flutter/material.dart';
import '../repositories/anggota_repo.dart';
import '../models/anggota.dart';

class AnggotaPage extends StatefulWidget { const AnggotaPage({super.key}); @override State<AnggotaPage> createState() => _AnggotaPageState(); }

class _AnggotaPageState extends State<AnggotaPage> {
  final repo = AnggotaRepo(); String? q;
  @override Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Anggota')),
      body: Column(children: [
        Padding(
          padding: const EdgeInsets.all(8), child: TextField(decoration: const InputDecoration(prefixIcon: Icon(Icons.search), hintText: 'Cari'), onChanged: (v){ setState(() => q = v); }),
        ),
        Expanded(child: FutureBuilder(future: repo.all(q: q), builder: (_, s) {
          if (!s.hasData) return const Center(child: CircularProgressIndicator());
          final items = s.data as List<Anggota>;
          return ListView.builder(itemCount: items.length, itemBuilder: (_, i){
            final a = items[i];
            return ListTile(title: Text(a.nama), subtitle: Text(a.noHp ?? '-'), trailing: Row(mainAxisSize: MainAxisSize.min, children: [
              IconButton(icon: const Icon(Icons.edit), onPressed: () => _form(a: a)),
              IconButton(icon: const Icon(Icons.delete), onPressed: () async { await repo.delete(a.id!); setState((){}); }),
            ]));
          });
        })),
      ]),
      floatingActionButton: FloatingActionButton.extended(onPressed: () => _form(), label: const Text('Tambah'), icon: const Icon(Icons.add)),
    );
  }

  Future<void> _form({Anggota? a}) async {
    final namaC = TextEditingController(text: a?.nama);
    final alamatC = TextEditingController(text: a?.alamat);
    final noC = TextEditingController(text: a?.noHp);
    final ok = await showDialog<bool>(context: context, builder: (_) => AlertDialog(
      title: Text(a == null ? 'Tambah Anggota' : 'Ubah Anggota'),
      content: SizedBox(width: 360, child: Column(mainAxisSize: MainAxisSize.min, children: [
        TextField(controller: namaC, decoration: const InputDecoration(labelText: 'Nama')), 
        TextField(controller: alamatC, decoration: const InputDecoration(labelText: 'Alamat')), 
        TextField(controller: noC, decoration: const InputDecoration(labelText: 'No HP')),
      ])),
      actions: [TextButton(onPressed: ()=>Navigator.pop(context,false), child: const Text('Batal')), FilledButton(onPressed: ()=>Navigator.pop(context,true), child: const Text('Simpan'))],
    ));
    if (ok == true) {
      final data = Anggota(id: a?.id, nama: namaC.text, alamat: alamatC.text, noHp: noC.text);
      
      if (a == null) { await repo.insert(data); } else { await repo.update(data); }
      setState((){});
    }
  }
}
