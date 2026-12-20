import 'package:flutter/material.dart';

import '../models/buku.dart';
import 'tombol_favorit.dart';

class BukuCard extends StatelessWidget {
  final Buku buku;
  final VoidCallback? onTap;

  const BukuCard({super.key, required this.buku, this.onTap});

  @override
  Widget build(BuildContext context) {
    final warnaStatus = buku.tersedia ? Colors.green : Colors.deepOrange;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          child: Row(
            children: [
              CircleAvatar(
                backgroundColor: Theme.of(context).colorScheme.primaryContainer,
                child: Text(
                  buku.judul.isEmpty ? '?' : buku.judul[0].toUpperCase(),
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      buku.judul,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      '${buku.penulis} · ${buku.tahun}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    const SizedBox(height: 5),
                    Chip(
                      visualDensity: VisualDensity.compact,
                      label: Text(buku.status),
                      backgroundColor: warnaStatus.withValues(alpha: 0.12),
                      side: BorderSide.none,
                      labelStyle: TextStyle(color: warnaStatus, fontSize: 11),
                      padding: EdgeInsets.zero,
                    ),
                  ],
                ),
              ),
              TombolFavorit(),
            ],
          ),
        ),
      ),
    );
  }
}
