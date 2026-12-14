import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:prak_arsitektur_tugas/mvc/layar_mvc.dart';
import 'package:prak_arsitektur_tugas/mvvm/layar_mvvm.dart';

void main() {
  for (final kasus in [
    (nama: 'MVC', layar: const LayarMvc()),
    (nama: 'MVVM', layar: const LayarMvvm()),
  ]) {
    testWidgets('alur tambah, validasi, dan selesai pada layar ${kasus.nama}', (
      tester,
    ) async {
      await tester.pumpWidget(MaterialApp(home: kasus.layar));

      expect(find.text('Belum ada tugas.'), findsOneWidget);
      expect(find.text('0 dari 0 selesai'), findsOneWidget);

      // Uji validasi input < 4 karakter
      await tester.enterText(find.byKey(const ValueKey('judul-tugas')), 'abc');
      await tester.tap(find.text('Tambah tugas'));
      await tester.pump();
      expect(find.text('Judul minimal 4 karakter.'), findsOneWidget);

      // Tambah dua tugas valid
      await tester.enterText(
        find.byKey(const ValueKey('judul-tugas')),
        'Belajar Arsitektur',
      );
      await tester.tap(find.text('Tambah tugas'));
      await tester.pump();

      await tester.enterText(
        find.byKey(const ValueKey('judul-tugas')),
        'Tulis Unit Test',
      );
      await tester.tap(find.text('Tambah tugas'));
      await tester.pump();

      expect(find.text('Judul minimal 4 karakter.'), findsNothing);
      expect(find.text('Belajar Arsitektur'), findsOneWidget);
      expect(find.text('Tulis Unit Test'), findsOneWidget);
      expect(find.text('0 dari 2 selesai'), findsOneWidget);

      // Centang tugas pertama sebagai selesai
      await tester.tap(find.byKey(const ValueKey(1)));
      await tester.pump();

      expect(find.text('1 dari 2 selesai'), findsOneWidget);
    });
  }
}
