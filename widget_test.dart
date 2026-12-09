import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:menu_umkm/main.dart';

void main() {
  testWidgets('Ikon favorit berubah dan SnackBar muncul saat diketuk',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MenuUmkmApp());

    final outline = find.byIcon(Icons.favorite_border).first;
    await tester.scrollUntilVisible(outline, 300);
    expect(find.byIcon(Icons.favorite), findsNothing);

    await tester.tap(outline);
    await tester.pump();

    expect(find.byIcon(Icons.favorite), findsOneWidget);
    expect(find.textContaining('ditambahkan ke favorit'), findsOneWidget);
  });
}
