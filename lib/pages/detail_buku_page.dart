import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../data/buku_service.dart';
import '../widgets/konten_terpusat.dart';

class DetailBukuPage extends StatelessWidget {
  final int id;

  const DetailBukuPage({super.key, required this.id});

  @override
  Widget build(BuildContext context) {
    final buku = BukuService.cariById(id);

    if (buku == null) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Buku tidak ditemukan'),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: () => context.go('/buku'),
              child: const Text('Kembali ke daftar'),
            ),
          ],
        ),
      );
    }

    final warna = buku.tersedia ? Colors.green : Colors.deepOrange;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: KontenTerpusat(
        lebarMaks: 700,
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(buku.judul, style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold)),
                const SizedBox(height: 20),
                _DetailRow(label: 'Penulis', value: buku.penulis),
                _DetailRow(label: 'Tahun terbit', value: '${buku.tahun}'),
                _DetailRow(label: 'Kategori', value: buku.kategori),
                const SizedBox(height: 8),
                Chip(
                  label: Text(buku.status),
                  backgroundColor: warna.withValues(alpha: 0.12),
                  labelStyle: TextStyle(color: warna),
                ),
                const SizedBox(height: 20),
                OutlinedButton.icon(
                  onPressed: () => context.go('/buku'),
                  icon: const Icon(Icons.arrow_back),
                  label: const Text('Kembali ke daftar'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final String label;
  final String value;

  const _DetailRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(width: 120, child: Text(label, style: const TextStyle(fontWeight: FontWeight.w600))),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}
