import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../data/buku_service.dart';
import '../models/buku.dart';
import '../widgets/buku_card.dart';
import '../widgets/konten_terpusat.dart';

class DaftarBukuPage extends StatefulWidget {
  const DaftarBukuPage({super.key});

  @override
  State<DaftarBukuPage> createState() => _DaftarBukuPageState();
}

class _DaftarBukuPageState extends State<DaftarBukuPage> {
  late Future<List<Buku>> _futureBuku;

  @override
  void initState() {
    super.initState();
    _futureBuku = BukuService.muatBuku();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Buku>>(
      future: _futureBuku,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          return Center(child: Text('Terjadi kesalahan: ${snapshot.error}'));
        }
        final buku = snapshot.data ?? [];

        return KontenTerpusat(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Daftar Buku', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text('Menampilkan ${buku.length} buku'),
                const SizedBox(height: 16),
                Expanded(
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      if (constraints.maxWidth < 600) {
                        return ListView.builder(
                          itemCount: buku.length,
                          itemBuilder: (context, index) => Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: BukuCard(
                              buku: buku[index],
                              onTap: () => context.push('/buku/${buku[index].id}'),
                            ),
                          ),
                        );
                      }
                      return GridView.builder(
                        itemCount: buku.length,
                        gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                          maxCrossAxisExtent: 400,
                          mainAxisSpacing: 12,
                          crossAxisSpacing: 12,
                          childAspectRatio: 3.1,
                        ),
                        itemBuilder: (context, index) => BukuCard(
                          buku: buku[index],
                          onTap: () => context.push('/buku/${buku[index].id}'),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
