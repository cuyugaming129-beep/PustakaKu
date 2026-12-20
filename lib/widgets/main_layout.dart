import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class MainLayout extends StatelessWidget {
  final Widget child;

  const MainLayout({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final path = GoRouterState.of(context).uri.path;

    return Scaffold(
      appBar: AppBar(
        title: const Text('PustakaKu', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Theme.of(context).colorScheme.surface,
        actions: [
          _MenuLink(label: 'Beranda', path: '/', active: path == '/'),
          _MenuLink(label: 'Daftar Buku', path: '/buku', active: path.startsWith('/buku')),
          _MenuLink(label: 'Tambah Buku', path: '/tambah', active: path == '/tambah'),
          const SizedBox(width: 12),
        ],
      ),
      body: child,
    );
  }
}

class _MenuLink extends StatelessWidget {
  final String label;
  final String path;
  final bool active;

  const _MenuLink({required this.label, required this.path, required this.active});

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: () => context.go(path),
      child: Text(
        label,
        style: TextStyle(
          fontWeight: active ? FontWeight.bold : FontWeight.normal,
          color: active ? Theme.of(context).colorScheme.primary : null,
        ),
      ),
    );
  }
}
