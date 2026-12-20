import 'package:flutter/material.dart';

class KartuStatistik extends StatelessWidget {
  final IconData ikon;
  final int angka;
  final String label;

  const KartuStatistik({
    super.key,
    required this.ikon,
    required this.angka,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(ikon, size: 28, color: Theme.of(context).colorScheme.primary),
            const SizedBox(height: 8),
            Text('$angka', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
            Text(label, textAlign: TextAlign.center, style: Theme.of(context).textTheme.bodySmall),
          ],
        ),
      ),
    );
  }
}
