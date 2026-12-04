# Tugas Rutin 5 - Halaman Menu UMKM Kuliner Medan

## Identitas
- **Nama** : Andika Veriando Saragih
- **NIM** : 4243550009
- **Mata Kuliah** : Pemrograman Mobile
- **Prodi / Fakultas** : Ilmu Komputer / Fakultas Matematika dan Ilmu Pengetahuan Alam (UNIMED)

---

## Tangkapan Layar Mode Terang dan Gelap

### Mode Terang
![Tangkapan Layar Mode Terang](mode-terang.png)

### Mode Gelap
![Tangkapan Layar Mode Gelap](mode-gelap.png)

---

## Diagram Widget Tree

```text
AplikasiUmkmMedan [StatefulWidget - mengelola ThemeMode]
 └── MaterialApp
      └── HalamanMenuUmkm [StatefulWidget - mengelola _filterKategori]
           └── Scaffold
                ├── AppBar [Stateless di dalamnya]
                │    └── IconButton (ganti tema terang/gelap)
                ├── FloatingActionButton.extended
                └── SingleChildScrollView
                     └── Column
                          ├── BagianKepalaUsaha [StatelessWidget]
                          │    └── Card -> Column -> [Image.network, Text, Text]
                          ├── KartuKontakUmkm [StatelessWidget]
                          │    └── Card -> Column -> [3x ListTile + Divider]
                          ├── SegmentedButton<String> (filter kategori)
                          ├── KartuMenu [StatelessWidget - per item menu]
                          │    └── Card -> Padding -> Row
                          │         ├── Column -> [Text nama, Text deskripsi, Wrap(Chip, Text harga)]
                          │         └── TombolFavorit [StatefulWidget - mengelola _difavoritkan]
                          │              └── IconButton (Icons.favorite / Icons.favorite_border)
                          └── OutlinedButton.icon (Tampilkan Semua Menu)