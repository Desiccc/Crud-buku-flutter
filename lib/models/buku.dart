class Buku {
  final int? id;
  final String judul;
  final String penulis;
  final String penerbit;
  final int tahun;
  final int stok;

  Buku({
    this.id,
    required this.judul,
    required this.penulis,
    required this.penerbit,
    required this.tahun,
    required this.stok,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'judul': judul,
        'penulis': penulis,
        'penerbit': penerbit,
        'tahun': tahun,
        'stok': stok,
      };

  factory Buku.fromMap(Map<String, dynamic> m) => Buku(
        id: m['id'] as int?,
        judul: m['judul'] as String,
        penulis: m['penulis'] as String,
        penerbit: m['penerbit'] as String,
        tahun: m['tahun'] as int,
        stok: m['stok'] as int,
      );
}
