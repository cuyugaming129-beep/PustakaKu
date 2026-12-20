class Validators {
  static String? wajib(String? value, [String label = 'Field']) {
    if (value == null || value.trim().isEmpty) {
      return '$label wajib diisi';
    }
    return null;
  }

  static String? tahun(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Tahun terbit wajib diisi';
    }

    final angka = int.tryParse(value.trim());
    if (angka == null) return 'Tahun harus berupa angka';

    final tahunSekarang = DateTime.now().year;
    if (angka < 1900 || angka > tahunSekarang) {
      return 'Tahun harus antara 1900 dan $tahunSekarang';
    }
    return null;
  }
}
