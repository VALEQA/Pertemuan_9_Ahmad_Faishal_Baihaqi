import 'package:flutter_test/flutter_test.dart';

import 'package:pertemuan9/main.dart';

void main() {
  testWidgets('Halaman menampilkan identitas mahasiswa', (tester) async {
    await tester.pumpWidget(const Pertemuan9App());

    expect(find.text('Ahmad Faishal Baihaqi'), findsOneWidget);
    expect(find.text('20240801192'), findsOneWidget);
  });

  testWidgets('Counter bertambah lalu reset', (tester) async {
    await tester.pumpWidget(const Pertemuan9App());

    expect(find.text('Jumlah klik: 0'), findsOneWidget);

    await tester.ensureVisible(find.text('Tambah'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Tambah'));
    await tester.pump();
    expect(find.text('Jumlah klik: 1'), findsOneWidget);

    await tester.ensureVisible(find.text('Reset'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Reset'));
    await tester.pump();
    expect(find.text('Jumlah klik: 0'), findsOneWidget);
  });
}
