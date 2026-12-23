import 'package:flutter/foundation.dart';
import '../models/foto_dokumentasi.dart';
import '../services/kamera_service.dart';

class DokumentasiProvider extends ChangeNotifier {
  final KameraService _kameraService = KameraService();
  final List<FotoDokumentasi> _daftarFoto = [];
  bool _sedangMemuat = false;

  List<FotoDokumentasi> get daftarFoto => List.unmodifiable(_daftarFoto);
  bool get kosong => _daftarFoto.isEmpty;
  bool get sedangMemuat => _sedangMemuat;

  Future<bool> tambahDariKamera({
    String judul = 'Dokumentasi Lapangan',
    String catatan = '',
  }) async {
    _sedangMemuat = true;
    notifyListeners();
    try {
      final path = await _kameraService.ambilDariKamera();
      if (path == null) return false;

      _daftarFoto.insert(
        0,
        FotoDokumentasi(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          pathFoto: path,
          judul: judul,
          catatan: catatan,
          waktuAmbil: DateTime.now(),
        ),
      );
      return true;
    } finally {
      _sedangMemuat = false;
      notifyListeners();
    }
  }

  Future<bool> tambahDariGaleri({
    String judul = 'Dokumentasi Lapangan',
    String catatan = '',
  }) async {
    _sedangMemuat = true;
    notifyListeners();
    try {
      final path = await _kameraService.ambilDariGaleri();
      if (path == null) return false;

      _daftarFoto.insert(
        0,
        FotoDokumentasi(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          pathFoto: path,
          judul: judul,
          catatan: catatan,
          waktuAmbil: DateTime.now(),
        ),
      );
      return true;
    } finally {
      _sedangMemuat = false;
      notifyListeners();
    }
  }

  void perbaruiCatatan(String id, String judulBaru, String catatanBaru) {
    final indeks = _daftarFoto.indexWhere((foto) => foto.id == id);
    if (indeks != -1) {
      _daftarFoto[indeks] = _daftarFoto[indeks].copyWith(
        judul: judulBaru,
        catatan: catatanBaru,
      );
      notifyListeners();
    }
  }

  void hapusFoto(String id) {
    _daftarFoto.removeWhere((foto) => foto.id == id);
    notifyListeners();
  }

  void ubahJudul(String id, String judulBaru) {
    final indeks = _daftarFoto.indexWhere((foto) => foto.id == id);
    if (indeks == -1) return;
    _daftarFoto[indeks] = _daftarFoto[indeks].copyWith(judul: judulBaru);
    notifyListeners();
  }

  void hapusBanyak(Set<String> ids) {
    _daftarFoto.removeWhere((foto) => ids.contains(foto.id));
    notifyListeners();
  }

  void tambahFoto(FotoDokumentasi foto) {
    _daftarFoto.insert(0, foto);
    notifyListeners();
  }
}