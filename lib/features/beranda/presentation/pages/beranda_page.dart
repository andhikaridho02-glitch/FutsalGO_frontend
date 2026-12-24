import 'package:material_ui/material_ui.dart';

import '../../domain/entities/lapangan_entity.dart';

class BerandaPage extends StatelessWidget {
  const BerandaPage({super.key});

  // Data contoh, nanti diganti dari GET /api/lapangan
  static const _daftar = [
    LapanganEntity(
      id: 1,
      nama: 'Lapangan A',
      jenisLantai: 'Vinyl',
      hargaPerJam: 100000,
    ),
    LapanganEntity(
      id: 2,
      nama: 'Lapangan B',
      jenisLantai: 'Rumput Sintetis',
      hargaPerJam: 120000,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final teks = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('FutsalGo')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text('Halo, selamat datang!', style: teks.headlineSmall),
              const SizedBox(height: 12),
              const Card(
                child: ListTile(
                  leading: Icon(Icons.stadium),
                  title: Text('FutsalGo Arena'),
                  subtitle: Text('Buka 08.00 - 23.00'),
                ),
              ),
              const SizedBox(height: 16),
              Text('Daftar Lapangan', style: teks.titleMedium),
              const SizedBox(height: 8),
              for (final lapangan in _daftar)
                Card(
                  child: ListTile(
                    leading: const Icon(Icons.sports_soccer),
                    title: Text(lapangan.nama),
                    subtitle: Text(lapangan.jenisLantai),
                    trailing: Text('Rp${lapangan.hargaPerJam}/jam'),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
