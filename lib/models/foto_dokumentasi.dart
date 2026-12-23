class FotoDokumentasi {
  final String id;
  final String pathFoto;
  final String judul;
  final String catatan;
  final DateTime waktuAmbil;

  FotoDokumentasi({
    required this.id,
    required this.pathFoto,
    required this.judul,
    this.catatan = '',
    required this.waktuAmbil,
  });

  factory FotoDokumentasi.dariPath(String pathFoto) {
    final sekarang = DateTime.now();
    return FotoDokumentasi(
      id: sekarang.millisecondsSinceEpoch.toString(),
      pathFoto: pathFoto,
      judul: 'Dokumentasi ${_formatTanggal(sekarang)}',
      waktuAmbil: sekarang,
    );
  }

  static String _formatTanggal(DateTime waktu) {
    final tgl = waktu.day.toString().padLeft(2, '0');
    final bln = waktu.month.toString().padLeft(2, '0');
    final jam = waktu.hour.toString().padLeft(2, '0');
    final mnt = waktu.minute.toString().padLeft(2, '0');
    return '$tgl/$bln/${waktu.year} $jam:$mnt';
  }

  FotoDokumentasi copyWith({
    String? id,
    String? pathFoto,
    String? judul,
    String? catatan,
    DateTime? waktuAmbil,
  }) {
    return FotoDokumentasi(
      id: id ?? this.id,
      pathFoto: pathFoto ?? this.pathFoto,
      judul: judul ?? this.judul,
      catatan: catatan ?? this.catatan,
      waktuAmbil: waktuAmbil ?? this.waktuAmbil,
    );
  }
}