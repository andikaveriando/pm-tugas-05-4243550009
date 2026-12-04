import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pm_tugas_05_4243550009/main.dart';

void main() {
  testWidgets('Menekan tombol favorit mengubah ikon dan menampilkan SnackBar',
      (tester) async {
    await tester.pumpWidget(const AplikasiUmkmMedan());

    expect(find.byIcon(Icons.favorite_border), findsWidgets);
    expect(find.byIcon(Icons.favorite), findsNothing);

    final tombolFavoritPertama = find.byIcon(Icons.favorite_border).first;
    await tester.ensureVisible(tombolFavoritPertama);
    await tester.pumpAndSettle();

    await tester.tap(tombolFavoritPertama);
    await tester.pump();

    expect(find.byIcon(Icons.favorite), findsOneWidget);
    expect(find.text('Lontong Medan Komplit ditambahkan ke favorit.'),
        findsOneWidget);
  });
}