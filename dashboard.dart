import 'package:flutter/material.dart';
import '../services/state.dart';
import '../repositories/griya_repo.dart';
import '../models/griya.dart';
import 'package:provider/provider.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});
  @override
  Widget build(BuildContext context) {
    final app = context.watch<AppState>();
    return Scaffold(
      appBar: AppBar(title: const Text('Dashboard'), actions: [
        IconButton(onPressed: () => Navigator.pushNamed(context, '/griya'), icon: const Icon(Icons.business)),
        IconButton(onPressed: () { context.read<AppState>().logout(); Navigator.pushReplacementNamed(context, '/login'); }, icon: const Icon(Icons.logout)),
      ]),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          FutureBuilder(
            future: GriyaRepo().all(),
            builder: (_, s) {
              final items = s.data as List<Griya>? ?? [];
              return Row(children: [
                const Text('Griya: '),
                const SizedBox(width: 12),
                DropdownButton<int?>(
                  value: app.griyaId,
                  items: items.map((g) => DropdownMenuItem(value: g.id, child: Text(g.nama))).toList(),
                  onChanged: (v) => context.read<AppState>().setGriya(v),
                ),
              ]);
            },
          ),
          const SizedBox(height: 16),
          Wrap(spacing: 12, runSpacing: 12, children: const [
            _CardNav(title: 'Anggota', icon: Icons.group, route: '/anggota'),
            _CardNav(title: 'Simpan Pinjam', icon: Icons.account_balance, route: '/pinjaman'),
            _CardNav(title: 'Barang Sembako', icon: Icons.inventory, route: '/barang'),
            _CardNav(title: 'Penjualan', icon: Icons.point_of_sale, route: '/penjualan'),
            _CardNav(title: 'Laporan', icon: Icons.summarize, route: '/laporan'),
          ]),
        ],
      ),
    );
  }
}

class _CardNav extends StatelessWidget {
  final String title; final IconData icon; final String route;
  const _CardNav({required this.title, required this.icon, required this.route});
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => Navigator.pushNamed(context, route),
      child: Card(child: SizedBox(width: 170, height: 100, child: Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
        Icon(icon, size: 32), const SizedBox(height: 8), Text(title)
      ])))),
    );
  }
}
