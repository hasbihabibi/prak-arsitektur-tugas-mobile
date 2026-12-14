import 'package:flutter/material.dart';

import '../ui/panel_tugas.dart';
import 'kontroler_tugas.dart';

class LayarMvc extends StatefulWidget {
  const LayarMvc({super.key, this.kontroler});

  final KontrolerTugas? kontroler;

  @override
  State<LayarMvc> createState() => _LayarMvcState();
}

class _LayarMvcState extends State<LayarMvc> {
  late final KontrolerTugas _kontroler;

  @override
  void initState() {
    super.initState();
    _kontroler = widget.kontroler ?? KontrolerTugas();
    _kontroler.onPerubahan = _segarkan;
  }

  void _segarkan() {
    if (mounted) {
      setState(() {});
    }
  }

  @override
  void dispose() {
    _kontroler.onPerubahan = null;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PanelTugas(
      judul: 'Daftar Tugas · MVC',
      daftar: _kontroler.daftarTampil,
      totalTugas: _kontroler.totalTugas,
      jumlahSelesai: _kontroler.jumlahSelesai,
      hanyaBelumSelesai: _kontroler.hanyaBelumSelesai,
      galat: _kontroler.galat,
      onTambah: _kontroler.tambahTugas,
      onUbahStatus: _kontroler.ubahStatus,
      onUbahFilter: _kontroler.ubahFilterBelumSelesai,
    );
  }
}
