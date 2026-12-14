import 'package:flutter/foundation.dart';

import '../data/repositori_tugas.dart';
import '../model/tugas.dart';

class KontrolerTugas {
  KontrolerTugas({RepositoriTugas? repositori, VoidCallback? onPerubahan})
    : _repositori = repositori ?? RepositoriTugas(),
      _onPerubahan = onPerubahan;

  final RepositoriTugas _repositori;
  VoidCallback? _onPerubahan;

  String? _galat;
  bool _hanyaBelumSelesai = false;

  set onPerubahan(VoidCallback? callback) => _onPerubahan = callback;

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
      _onPerubahan?.call();
      return false;
    }
    _galat = null;
    _repositori.tambah(input.trim());
    _onPerubahan?.call();
    return true;
  }

  void ubahStatus(int id) {
    _repositori.ubahStatus(id);
    _onPerubahan?.call();
  }

  void ubahFilterBelumSelesai(bool aktif) {
    _hanyaBelumSelesai = aktif;
    _onPerubahan?.call();
  }
}
