import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'pages/beranda_page.dart';
import 'pages/daftar_buku_page.dart';
import 'pages/detail_buku_page.dart';
import 'pages/tambah_buku_page.dart';
import 'widgets/main_layout.dart';

final GoRouter appRouter = GoRouter(
  routes: [
    ShellRoute(
      builder: (context, state, child) => MainLayout(child: child),
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => const BerandaPage(),
        ),
        GoRoute(
          path: '/buku',
          builder: (context, state) => const DaftarBukuPage(),
        ),
        GoRoute(
          path: '/buku/:id',
          builder: (context, state) {
            final id = int.tryParse(state.pathParameters['id'] ?? '') ?? -1;
            return DetailBukuPage(id: id);
          },
        ),
        GoRoute(
          path: '/tambah',
          builder: (context, state) => const TambahBukuPage(),
        ),
      ],
    ),
  ],
  errorBuilder: (context, state) => Scaffold(
    body: Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.error_outline, size: 64),
          const SizedBox(height: 12),
          Text('404 - Halaman tidak ditemukan', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 12),
          FilledButton(
            onPressed: () => context.go('/'),
            child: const Text('Kembali ke beranda'),
          ),
        ],
      ),
    ),
  ),
);
