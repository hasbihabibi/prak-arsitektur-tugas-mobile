import 'package:flutter_test/flutter_test.dart';
import 'package:prak_arsitektur_tugas/mvc/kontroler_tugas.dart';
import 'package:prak_arsitektur_tugas/mvvm/view_model_tugas.dart';

void main() {
  group('Pengujian Logika KontrolerTugas (MVC)', () {
    test('menolak input kurang dari 4 karakter dan menyimpan pesan galat', () {
      var jumlahDipanggil = 0;
      final kontroler = KontrolerTugas(onPerubahan: () => jumlahDipanggil++);

      final berhasil = kontroler.tambahTugas('abc');

      expect(berhasil, isFalse);
      expect(kontroler.galat, 'Judul minimal 4 karakter.');
      expect(kontroler.totalTugas, 0);
      expect(jumlahDipanggil, 1);
    });

    test('menambah tugas valid dan mengubah status selesai', () {
      final kontroler = KontrolerTugas();

      final berhasil = kontroler.tambahTugas('Rancang UI Flutter');
      expect(berhasil, isTrue);
      expect(kontroler.galat, isNull);
      expect(kontroler.totalTugas, 1);
      expect(kontroler.jumlahSelesai, 0);

      final idTugas = kontroler.daftarTampil.first.id;
      kontroler.ubahStatus(idTugas);

      expect(kontroler.jumlahSelesai, 1);
      expect(kontroler.daftarTampil.first.selesai, isTrue);
    });
  });

  group('Pengujian Logika ViewModelTugas (MVVM)', () {
    test('menolak input terlalu pendek dan memberi tahu listener', () {
      var notifikasi = 0;
      final vm = ViewModelTugas()..addListener(() => notifikasi++);

      final berhasil = vm.tambahTugas('  x  ');

      expect(berhasil, isFalse);
      expect(vm.galat, 'Judul minimal 4 karakter.');
      expect(vm.totalTugas, 0);
      expect(notifikasi, 1);
    });

    test('menambah tugas valid dan memperbarui jumlahSelesai', () {
      var notifikasi = 0;
      final vm = ViewModelTugas()..addListener(() => notifikasi++);

      expect(vm.tambahTugas('Integrasi API REST'), isTrue);
      expect(vm.galat, isNull);
      expect(vm.totalTugas, 1);

      final idTugas = vm.daftarTampil.first.id;
      vm.ubahStatus(idTugas);

      expect(vm.jumlahSelesai, 1);
      expect(notifikasi, 2);
    });
  });
}
