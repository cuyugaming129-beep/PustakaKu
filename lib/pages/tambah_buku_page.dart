import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../core/validators.dart';
import '../data/buku_service.dart';
import '../models/buku.dart';
import '../widgets/konten_terpusat.dart';

class TambahBukuPage extends StatefulWidget {
  const TambahBukuPage({super.key});

  @override
  State<TambahBukuPage> createState() => _TambahBukuPageState();
}

class _TambahBukuPageState extends State<TambahBukuPage> {
  final _formKey = GlobalKey<FormState>();
  final _judulController = TextEditingController();
  final _penulisController = TextEditingController();
  final _tahunController = TextEditingController();
  String? _kategori;
  bool _tersedia = true;

  @override
  void dispose() {
    _judulController.dispose();
    _penulisController.dispose();
    _tahunController.dispose();
    super.dispose();
  }

  void _resetForm() {
    _formKey.currentState?.reset();
    _judulController.clear();
    _penulisController.clear();
    _tahunController.clear();
    setState(() {
      _kategori = null;
      _tersedia = true;
    });
  }

  void _simpan() {
    if (!_formKey.currentState!.validate()) return;

    final buku = Buku(
      id: BukuService.idBaru,
      judul: _judulController.text.trim(),
      penulis: _penulisController.text.trim(),
      tahun: int.parse(_tahunController.text.trim()),
      kategori: _kategori!,
      tersedia: _tersedia,
    );

    BukuService.tambah(buku);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Buku ${buku.judul} berhasil ditambahkan')),
    );
    context.go('/buku');
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: KontenTerpusat(
        lebarMaks: 480,
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Form(
              key: _formKey,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text('Tambah Buku', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 20),
                  TextFormField(
                    controller: _judulController,
                    decoration: const InputDecoration(labelText: 'Judul buku', border: OutlineInputBorder()),
                    validator: (value) {
                      final hasil = Validators.wajib(value, 'Judul');
                      if (hasil != null) return hasil;
                      if (value!.trim().length < 3) return 'Judul minimal 3 karakter';
                      return null;
                    },
                  ),
                  const SizedBox(height: 14),
                  TextFormField(
                    controller: _penulisController,
                    decoration: const InputDecoration(labelText: 'Penulis', border: OutlineInputBorder()),
                    validator: (value) => Validators.wajib(value, 'Penulis'),
                  ),
                  const SizedBox(height: 14),
                  TextFormField(
                    controller: _tahunController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: 'Tahun terbit', border: OutlineInputBorder()),
                    validator: Validators.tahun,
                  ),
                  const SizedBox(height: 14),
                  DropdownButtonFormField<String>(
                    value: _kategori,
                    decoration: const InputDecoration(labelText: 'Kategori', border: OutlineInputBorder()),
                    items: const [
                      DropdownMenuItem(value: 'Novel', child: Text('Novel')),
                      DropdownMenuItem(value: 'Pengembangan Diri', child: Text('Pengembangan Diri')),
                      DropdownMenuItem(value: 'Teknologi', child: Text('Teknologi')),
                    ],
                    onChanged: (value) => setState(() => _kategori = value),
                    validator: (value) => value == null ? 'Kategori wajib dipilih' : null,
                  ),
                  const SizedBox(height: 8),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Buku tersedia'),
                    value: _tersedia,
                    onChanged: (value) => setState(() => _tersedia = value),
                  ),
                  const SizedBox(height: 16),
                  FilledButton.icon(
                    onPressed: _simpan,
                    icon: const Icon(Icons.save),
                    label: const Text('Simpan'),
                  ),
                  const SizedBox(height: 8),
                  OutlinedButton(
                    onPressed: _resetForm,
                    child: const Text('Reset'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
