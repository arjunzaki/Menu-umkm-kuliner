# Menu-umkm-kuliner

A. Identitas
• Nama: Muhammad Dzaki Arjun
• Nim: 4243550010
• Kelas: Psik 24D

B. Main.dart
import 'package:flutter/material.dart';

void main() => runApp(const MenuUmkmApp());

class MenuUmkmApp extends StatelessWidget {
  const MenuUmkmApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Warna hanya didefinisikan lewat seed, lalu dibaca dari Theme.
    const seed = Colors.deepOrange;
    return MaterialApp(
      title: 'Menu UMKM Kuliner',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: seed),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: seed,
          brightness: Brightness.dark,
        ),
      ),
      themeMode: ThemeMode.system,
      home: const HalamanMenu(),
    );
  }
}


C. Widget test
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

D. Diagram Widget Tree
MaterialApp (theme, darkTheme)
└─ Scaffold
   ├─ AppBar
   └─ ListView
      ├─ Header (gambar, nama)
      ├─ Card kontak (ListTile x3)
      └─ KartuMenu x4            (Stateless)
         └─ TombolFavorit        (Stateful)

E. Penggunaan AI
AI digunakan saat mensempurnakan program dan menambahakan
progran copy paste dari AI chatgpt dan claude
