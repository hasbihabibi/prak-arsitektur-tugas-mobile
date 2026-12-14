import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:prak_arsitektur_tugas/mvc/layar_mvc.dart';
import 'package:prak_arsitektur_tugas/mvvm/layar_mvvm.dart';

void main() {
  for (final kasus in [
    (nama: 'MVC', layar: const LayarMvc()),
    (nama: 'MVVM', layar: const LayarMvvm()),
  ]) {
    testWidgets('filter Belum selesai bekerja konsisten pada ${kasus.nama}', (
      tester,
    ) async {
      await tester.pumpWidget(MaterialApp(home: kasus.layar));

      // Tambah dua tugas
      await tester.enterText(
        find.byKey(const ValueKey('judul-tugas')),
        'Tugas Pertama',
      );
      await tester.tap(find.text('Tambah tugas'));
      await tester.pump();

      await tester.enterText(
        find.byKey(const ValueKey('judul-tugas')),
        'Tugas Kedua',
      );
      await tester.tap(find.text('Tambah tugas'));
      await tester.pump();

      // Tandai Tugas Pertama selesai
      await tester.tap(find.byKey(const ValueKey(1)));
      await tester.pump();
      expect(find.text('1 dari 2 selesai'), findsOneWidget);

      // Aktifkan filter "Belum selesai"
      await tester.tap(find.byKey(const ValueKey('filter-belum-selesai')));
      await tester.pump();

      // Tugas Pertama tersembunyi, Tugas Kedua tampil, penghitung tetap 1 dari 2
      expect(find.text('Tugas Pertama'), findsNothing);
      expect(find.text('Tugas Kedua'), findsOneWidget);
      expect(find.text('1 dari 2 selesai'), findsOneWidget);

      // Centang Tugas Kedua saat filter aktif -> langsung menghilang dari daftar
      await tester.tap(find.byKey(const ValueKey(2)));
      await tester.pump();

      expect(find.text('Tugas Kedua'), findsNothing);
      expect(find.text('Semua tugas sudah selesai.'), findsOneWidget);
      expect(find.text('2 dari 2 selesai'), findsOneWidget);

      // Matikan kembali filter -> kedua tugas muncul kembali
      await tester.tap(find.byKey(const ValueKey('filter-belum-selesai')));
      await tester.pump();

      expect(find.text('Tugas Pertama'), findsOneWidget);
      expect(find.text('Tugas Kedua'), findsOneWidget);
    });
  }
}
