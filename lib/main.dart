import 'package:material_ui/material_ui.dart';

void main() => runApp(const AplikasiUmkmMedan());

class MenuKuliner {
  const MenuKuliner({
    required this.nama,
    required this.harga,
    required this.kategori,
    required this.deskripsi,
  });

  final String nama;
  final int harga;
  final String kategori;
  final String deskripsi;
}

const List<MenuKuliner> _daftarMenuMedan = [
  MenuKuliner(
    nama: 'Lontong Medan Komplit',
    harga: 22000,
    kategori: 'Sarapan',
    deskripsi: 'Lontong sayur santan gurih, tauco, teri kacang, telur balado, dan rendang.',
  ),
  MenuKuliner(
    nama: 'Mie Gomak Kuah',
    harga: 20000,
    kategori: 'Utama',
    deskripsi: 'Mie lidi khas Batak dengan kuah santan andaliman yang harum dan hangat.',
  ),
  MenuKuliner(
    nama: 'Sate Kerang Medan',
    harga: 18000,
    kategori: 'Cemilan',
    deskripsi: 'Sate kerang bumbu rempah manis gurih, cocok disantap hangat.',
  ),
  MenuKuliner(
    nama: 'Nasi Goreng Teri Medan',
    harga: 24000,
    kategori: 'Utama',
    deskripsi: 'Nasi goreng kampung dengan teri Medan renyah, cabai rawit, dan acar segar.',
  ),
  MenuKuliner(
    nama: 'Teh Susu Telur (TST) Hangat',
    harga: 15000,
    kategori: 'Minuman',
    deskripsi: 'Racikan teh pekat, susu kental manis, dan kocokan telur madu.',
  ),
];

class AplikasiUmkmMedan extends StatefulWidget {
  const AplikasiUmkmMedan({super.key});

  @override
  State<AplikasiUmkmMedan> createState() => _AplikasiUmkmMedanState();
}

class _AplikasiUmkmMedanState extends State<AplikasiUmkmMedan> {
  ThemeMode _modeTema = ThemeMode.light;

  void _gantiTema() {
    setState(() {
      _modeTema =
          _modeTema == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    const benihWarna = Color(0xFF8B2635);
    return MaterialApp(
      title: 'Dapur Sopo Medan',
      debugShowCheckedModeBanner: false,
      themeMode: _modeTema,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: benihWarna,
          brightness: Brightness.light,
        ),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: benihWarna,
          brightness: Brightness.dark,
        ),
      ),
      home: HalamanMenuUmkm(
        modeTema: _modeTema,
        onGantiTema: _gantiTema,
      ),
    );
  }
}

class HalamanMenuUmkm extends StatefulWidget {
  const HalamanMenuUmkm({
    super.key,
    required this.modeTema,
    required this.onGantiTema,
  });

  final ThemeMode modeTema;
  final VoidCallback onGantiTema;

  @override
  State<HalamanMenuUmkm> createState() => _HalamanMenuUmkmState();
}

class _HalamanMenuUmkmState extends State<HalamanMenuUmkm> {
  String _filterKategori = 'Semua';

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;
    final teks = Theme.of(context).textTheme;
    final adalahGelap = widget.modeTema == ThemeMode.dark;

    final menuTersaring = _filterKategori == 'Semua'
        ? _daftarMenuMedan
        : _daftarMenuMedan
            .where((item) => item.kategori == _filterKategori)
            .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dapur Sopo Medan'),
        actions: [
          IconButton(
            onPressed: widget.onGantiTema,
            tooltip: adalahGelap ? 'Mode Terang' : 'Mode Gelap',
            icon: Icon(
              adalahGelap ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Silakan pilih menu favorit lalu hubungi kontak UMKM.'),
            ),
          );
        },
        icon: const Icon(Icons.restaurant_menu),
        label: const Text('Pesan'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const BagianKepalaUsaha(),
            const SizedBox(height: 16),
            Text(
              'Informasi Usaha',
              style: teks.titleMedium?.copyWith(color: skema.primary),
            ),
            const SizedBox(height: 8),
            const KartuKontakUmkm(),
            const SizedBox(height: 16),
            Text(
              'Kategori Menu',
              style: teks.titleMedium?.copyWith(color: skema.primary),
            ),
            const SizedBox(height: 8),
            SegmentedButton<String>(
              segments: const [
                ButtonSegment(value: 'Semua', label: Text('Semua')),
                ButtonSegment(value: 'Sarapan', label: Text('Sarapan')),
                ButtonSegment(value: 'Utama', label: Text('Utama')),
                ButtonSegment(value: 'Cemilan', label: Text('Cemilan')),
              ],
              selected: {_filterKategori},
              onSelectionChanged: (pilihan) {
                setState(() {
                  _filterKategori = pilihan.first;
                });
              },
            ),
            const SizedBox(height: 16),
            Text(
              'Daftar Menu',
              style: teks.titleMedium?.copyWith(color: skema.primary),
            ),
            const SizedBox(height: 8),
            ...menuTersaring.map(
              (menu) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: KartuMenu(
                  nama: menu.nama,
                  harga: menu.harga,
                  kategori: menu.kategori,
                  deskripsi: menu.deskripsi,
                ),
              ),
            ),
            const SizedBox(height: 8),
            OutlinedButton.icon(
              onPressed: () {
                setState(() {
                  _filterKategori = 'Semua';
                });
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Menampilkan semua menu UMKM.')),
                );
              },
              icon: const Icon(Icons.refresh),
              label: const Text('Tampilkan Semua Menu'),
            ),
            const SizedBox(height: 72),
          ],
        ),
      ),
    );
  }
}

class BagianKepalaUsaha extends StatelessWidget {
  const BagianKepalaUsaha({super.key});

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;
    final teks = Theme.of(context).textTheme;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 150,
            width: double.infinity,
            color: skema.primaryContainer,
            child: Image.network(
              'https://images.unsplash.com/photo-1555939594-58d7cb561ad1?auto=format&fit=crop&w=900&q=80',
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Center(
                child: Icon(
                  Icons.ramen_dining,
                  size: 56,
                  color: skema.onPrimaryContainer,
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Dapur Sopo Medan',
                  style: teks.headlineSmall?.copyWith(
                    color: skema.onSurface,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Kuliner khas Medan rumahan dengan racikan bumbu rempah asli untuk sarapan, makan siang, dan camilan sore.',
                  style: teks.bodyMedium?.copyWith(
                    color: skema.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class KartuKontakUmkm extends StatelessWidget {
  const KartuKontakUmkm({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        children: [
          ListTile(
            leading: const Icon(Icons.location_on_outlined),
            title: const Text('Jl. Dr. Mansyur No. 88, Medan Baru'),
            subtitle: const Text('Lokasi kedai'),
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Alamat kedai dipilih.')),
              );
            },
          ),
          const Divider(height: 1),
          ListTile(
            leading: const Icon(Icons.phone_outlined),
            title: const Text('+62 812-6500-4243'),
            subtitle: const Text('Telepon / WhatsApp pemesanan'),
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Nomor kontak kedai dipilih.')),
              );
            },
          ),
          const Divider(height: 1),
          ListTile(
            leading: const Icon(Icons.schedule_outlined),
            title: const Text('Senin – Minggu, 07.00 – 21.00 WIB'),
            subtitle: const Text('Jam operasional'),
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Jam buka kedai dipilih.')),
              );
            },
          ),
        ],
      ),
    );
  }
}

class KartuMenu extends StatelessWidget {
  const KartuMenu({
    super.key,
    required this.nama,
    required this.harga,
    required this.kategori,
    required this.deskripsi,
  });

  final String nama;
  final int harga;
  final String kategori;
  final String deskripsi;

  String _formatRupiah(int nilai) {
    final teksAngka = nilai.toString();
    final buffer = StringBuffer();
    for (var i = 0; i < teksAngka.length; i++) {
      if (i > 0 && (teksAngka.length - i) % 3 == 0) {
        buffer.write('.');
      }
      buffer.write(teksAngka[i]);
    }
    return 'Rp ${buffer.toString()}';
  }

  @override
  Widget build(BuildContext context) {
    final skema = Theme.of(context).colorScheme;
    final teks = Theme.of(context).textTheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(nama, style: teks.titleMedium),
                  const SizedBox(height: 4),
                  Text(
                    deskripsi,
                    style: teks.bodySmall?.copyWith(
                      color: skema.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Chip(label: Text(kategori)),
                      Text(
                        _formatRupiah(harga),
                        style: teks.titleSmall?.copyWith(
                          color: skema.primary,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            TombolFavorit(namaMenu: nama),
          ],
        ),
      ),
    );
  }
}

class TombolFavorit extends StatefulWidget {
  const TombolFavorit({super.key, required this.namaMenu});

  final String namaMenu;

  @override
  State<TombolFavorit> createState() => _TombolFavoritState();
}

class _TombolFavoritState extends State<TombolFavorit> {
  bool _difavoritkan = false;

  void _toggleFavorit() {
    setState(() {
      _difavoritkan = !_difavoritkan;
    });
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          _difavoritkan
              ? '${widget.namaMenu} ditambahkan ke favorit.'
              : '${widget.namaMenu} dihapus dari favorit.',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: _toggleFavorit,
      tooltip: _difavoritkan ? 'Hapus favorit' : 'Tandai favorit',
      icon: Icon(
        _difavoritkan ? Icons.favorite : Icons.favorite_border,
      ),
    );
  }
}