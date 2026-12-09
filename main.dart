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

class HalamanMenu extends StatelessWidget {
  const HalamanMenu({super.key});

  static const List<Map<String, String>> _menu = [
    {'nama': 'Nasi Goreng Spesial', 'harga': 'Rp 18.000', 'kategori': 'Makanan'},
    {'nama': 'Soto Ayam', 'harga': 'Rp 15.000', 'kategori': 'Makanan'},
    {'nama': 'Es Teh Manis', 'harga': 'Rp 5.000', 'kategori': 'Minuman'},
    {'nama': 'Pisang Goreng', 'harga': 'Rp 8.000', 'kategori': 'Camilan'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Menu UMKM Kuliner')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const _Header(),
          const SizedBox(height: 16),
          const _KartuKontak(),
          const SizedBox(height: 16),
          for (final m in _menu)
            KartuMenu(
              nama: m['nama']!,
              harga: m['harga']!,
              kategori: m['kategori']!,
            ),
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Column(
      children: [
        Container(
          height: 140,
          width: double.infinity,
          decoration: BoxDecoration(
            color: cs.primaryContainer,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Icon(Icons.restaurant, size: 72, color: cs.onPrimaryContainer),
        ),
        const SizedBox(height: 12),
        Text(
          'Warung Bu Sari',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
      ],
    );
  }
}

class _KartuKontak extends StatelessWidget {
  const _KartuKontak();

  @override
  Widget build(BuildContext context) {
    return const Card(
      child: Column(
        children: [
          ListTile(
            leading: Icon(Icons.phone),
            title: Text('Telepon'),
            subtitle: Text('0812-3456-7890'),
          ),
          ListTile(
            leading: Icon(Icons.chat),
            title: Text('WhatsApp'),
            subtitle: Text('0812-3456-7890'),
          ),
          ListTile(
            leading: Icon(Icons.location_on),
            title: Text('Alamat'),
            subtitle: Text('Jl. Melati No. 12, Yogyakarta'),
          ),
        ],
      ),
    );
  }
}

/// Stateless: semua datanya tetap (parameter), tidak berubah sendiri.
class KartuMenu extends StatelessWidget {
  const KartuMenu({
    super.key,
    required this.nama,
    required this.harga,
    required this.kategori,
  });

  final String nama;
  final String harga;
  final String kategori;

  @override
  Widget build(BuildContext context) {
    final tt = Theme.of(context).textTheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 8, 12),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(nama, style: tt.titleMedium),
                  const SizedBox(height: 4),
                  Text(harga, style: tt.bodyMedium),
                  const SizedBox(height: 8),
                  Chip(label: Text(kategori)),
                ],
              ),
            ),
            TombolFavorit(namaMenu: nama),
          ],
        ),
      ),
    );
  }
}

/// Stateful kecil: hanya bagian ini yang menyimpan status favorit.
class TombolFavorit extends StatefulWidget {
  const TombolFavorit({super.key, required this.namaMenu});

  final String namaMenu;

  @override
  State<TombolFavorit> createState() => _TombolFavoritState();
}

class _TombolFavoritState extends State<TombolFavorit> {
  bool _favorit = false;

  void _toggle() {
    setState(() => _favorit = !_favorit);
    final pesan = _favorit
        ? '${widget.namaMenu} ditambahkan ke favorit'
        : '${widget.namaMenu} dihapus dari favorit';
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(pesan)));
  }

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: 'Favorit',
      onPressed: _toggle,
      icon: Icon(_favorit ? Icons.favorite : Icons.favorite_border),
      color: _favorit ? Theme.of(context).colorScheme.error : null,
    );
  }
}
