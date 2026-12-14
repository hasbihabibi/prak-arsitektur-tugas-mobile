import 'package:flutter/foundation.dart';

import '../data/repositori_tugas.dart';
import '../model/tugas.dart';

class ViewModelTugas extends ChangeNotifier {
  ViewModelTugas({RepositoriTugas? repositori})
    : _repositori = repositori ?? RepositoriTugas();

  final RepositoriTugas _repositori;

  String? _galat;
  bool _hanyaBelumSelesai = false;

  String? get galat => _galat;
  bool get hanyaBelumSelesai => _hanyaBelumSelesai;

  int get totalTugas => _repositori.daftar.length;

  int get jumlahSelesai =>
      _repositori.daftar.where((tugas) => tugas.selesai).length;

  List<Tugas> get daftarTampil {
    if (_hanyaBelumSelesai) {
      return _repositori.daftar.where((tugas) => !tugas.selesai).toList();
    }
    return _repositori.daftar;
  }

  bool tambahTugas(String input) {
    final pesanGalat = validasiJudul(input);
    if (pesanGalat != null) {
      _galat = pesanGalat;
      notifyListeners();
      return false;
    }
    _galat = null;
    _repositori.tambah(input.trim());
    notifyListeners();
    return true;
  }

  void ubahStatus(int id) {
    _repositori.ubahStatus(id);
    notifyListeners();
  }

  void ubahFilterBelumSelesai(bool aktif) {
    _hanyaBelumSelesai = aktif;
    notifyListeners();
  }
}
