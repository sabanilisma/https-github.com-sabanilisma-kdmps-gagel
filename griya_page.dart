import 'package:flutter/material.dart';
import '../models/griya.dart';
import '../repositories/griya_repo.dart';
import '../services/state.dart';
import 'package:provider/provider.dart';

class GriyaPage extends StatefulWidget { const GriyaPage({super.key}); @override State<GriyaPage> createState() => _GriyaPageState(); }

class _GriyaPageState extends State<GriyaPage> {
  final repo = GriyaRepo();
  @override Widget build(BuildContext context) {
    final app = context.watch<AppState>();
    return Scaffold(
      appBar: AppBar(title: const Text('Griya/Unit Usaha')),
      body: FutureBuilder(future: repo.all(), builder: (_, s){
        if (!s.hasData) return const Center(child: CircularProgressIndicator());
        final items = s.data as List<Griya>;
        return ListView.builder(itemCount: items.length, itemBuilder: (_, i){
          final g = items[i]; final selected = app.griyaId == g.id;
          return ListTile(
            leading: Icon(selected ? Icons.check_circle : Icons.business),
            title: Text(g.nama), subtitle: Text(g.alamat ?? '-'),
            onTap: ()=>context.read<AppState>().setGriya(g.id),
            trailing: IconButton(icon: const Icon(Icons.edit), onPressed: ()=>_form(g: g)),
          );
        });
      }),
      floatingActionButton: FloatingActionButton.extended(onPressed: ()=>_form(), icon: const Icon(Icons.add), label: const Text('Tambah')),
    );
  }

  Future<void> _form({Griya? g}) async {
    final namaC = TextEditingController(text: g?.nama);
    final alamatC = TextEditingController(text: g?.alamat);
    final ok = await showDialog<bool>(context: context, builder: (_)=>AlertDialog(
      title: Text(g == null ? 'Tambah Griya' : 'Ubah Griya'),
      content: SizedBox(width: 360, child: Column(mainAxisSize: MainAxisSize.min, children: [
        TextField(controller: namaC, decoration: const InputDecoration(labelText: 'Nama')),
        TextField(controller: alamatC, decoration: const InputDecoration(labelText: 'Alamat')),
      ])),
      actions: [TextButton(onPressed: ()=>Navigator.pop(context,false), child: const Text('Batal')), FilledButton(onPressed: ()=>Navigator.pop(context,true), child: const Text('Simpan'))],
    ));
    if (ok == true) {
      final data = Griya(id: g?.id, nama: namaC.text, alamat: alamatC.text);
      if (g == null) { await repo.insert(data); } else { await repo.update(data); }
      if (mounted) setState((){});
    }
  }
}
