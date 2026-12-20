import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../data/buku_service.dart';
import '../widgets/buku_card.dart';
import '../widgets/kartu_statistik.dart';
import '../widgets/konten_terpusat.dart';

class BerandaPage extends StatelessWidget {
  const BerandaPage({super.key});

  @override
  Widget build(BuildContext context) {
    final bukuTerbaru = BukuService.semua.take(3).toList();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: KontenTerpusat(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 200,
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF244B78), Color(0xFF5685B8)],
                  begin: Alignment.bottomLeft,
                  end: Alignment.topRight,
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Stack(
                children: [
                  const Positioned(
                    left: 24,
                    bottom: 24,
                    child: SizedBox(
                      width: 250,
                      child: Text(
                        'Selamat datang di PustakaKu',
                        style: TextStyle(color: Colors.white, fontSize: 25, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                  Positioned(
                    right: 28,
                    top: 28,
                    child: Icon(Icons.menu_book, size: 110, color: Colors.white.withValues(alpha: 0.8)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            LayoutBuilder(
              builder: (context, constraints) {
                final compact = constraints.maxWidth < 500;
                return Row(
                  children: [
                    Expanded(child: KartuStatistik(ikon: Icons.library_books, angka: BukuService.semua.length, label: 'Total Buku')),
                    SizedBox(width: compact ? 4 : 12),
                    Expanded(child: KartuStatistik(ikon: Icons.check_circle_outline, angka: BukuService.jumlahTersedia, label: 'Tersedia')),
                    SizedBox(width: compact ? 4 : 12),
                    Expanded(child: KartuStatistik(ikon: Icons.menu_book, angka: BukuService.jumlahDipinjam, label: 'Dipinjam')),
                  ],
                );
              },
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Koleksi Terbaru', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
                TextButton(
                  onPressed: () => context.go('/buku'),
                  child: const Text('Lihat semua buku'),
                ),
              ],
            ),
            const SizedBox(height: 8),
            ...bukuTerbaru.map(
              (buku) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: BukuCard(
                  buku: buku,
                  onTap: () => context.push('/buku/${buku.id}'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
