class Buku {
  final int id;
  final String judul;
  final String penulis;
  final int tahun;
  final String kategori;
  final bool tersedia;

  const Buku({
    required this.id,
    required this.judul,
    required this.penulis,
    required this.tahun,
    required this.kategori,
    this.tersedia = true,
  });

  factory Buku.fromJson(Map<String, dynamic> json) {
    return Buku(
      id: json['id'] as int,
      judul: json['judul'] as String,
      penulis: json['penulis'] as String,
      tahun: json['tahun'] as int,
      kategori: json['kategori'] as String,
      tersedia: json['tersedia'] as bool? ?? true,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'judul': judul,
        'penulis': penulis,
        'tahun': tahun,
        'kategori': kategori,
        'tersedia': tersedia,
      };

  String get status => tersedia ? 'Tersedia' : 'Dipinjam';
}
