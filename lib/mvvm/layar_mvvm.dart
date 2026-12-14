import 'package:flutter/material.dart';

import '../ui/panel_tugas.dart';
import 'view_model_tugas.dart';

class LayarMvvm extends StatefulWidget {
  const LayarMvvm({super.key, this.viewModel});

  final ViewModelTugas? viewModel;

  @override
  State<LayarMvvm> createState() => _LayarMvvmState();
}

class _LayarMvvmState extends State<LayarMvvm> {
  late final ViewModelTugas _viewModel;
  late final bool _milikSendiri;

  @override
  void initState() {
    super.initState();
    _milikSendiri = widget.viewModel == null;
    _viewModel = widget.viewModel ?? ViewModelTugas();
  }

  @override
  void dispose() {
    if (_milikSendiri) {
      _viewModel.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _viewModel,
      builder: (context, _) {
        return PanelTugas(
          judul: 'Daftar Tugas · MVVM',
          daftar: _viewModel.daftarTampil,
          totalTugas: _viewModel.totalTugas,
          jumlahSelesai: _viewModel.jumlahSelesai,
          hanyaBelumSelesai: _viewModel.hanyaBelumSelesai,
          galat: _viewModel.galat,
          onTambah: _viewModel.tambahTugas,
          onUbahStatus: _viewModel.ubahStatus,
          onUbahFilter: _viewModel.ubahFilterBelumSelesai,
        );
      },
    );
  }
}
