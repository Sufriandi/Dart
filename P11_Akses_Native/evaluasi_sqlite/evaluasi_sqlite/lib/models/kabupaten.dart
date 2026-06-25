class Kabupaten {
  int? id;
  late String nama;
  late String logoUrl;
  late String pusatPemerintahan;
  late String bupati;
  late double luasWilayah;
  late int jumlahPenduduk;
  late int jumlahKecamatan;
  late int jumlahKelurahan;
  late int jumlahDesa;
  late String linkOfficial;

  Kabupaten({
    this.id,
    required this.nama,
    required this.logoUrl,
    required this.pusatPemerintahan,
    required this.bupati,
    required this.luasWilayah,
    required this.jumlahPenduduk,
    required this.jumlahKecamatan,
    required this.jumlahKelurahan,
    required this.jumlahDesa,
    required this.linkOfficial,
  });

  // Konstruktor dari Map database dengan Strict Type Safety
  Kabupaten.forMap(Map<String, dynamic> map) {
    id = map['id'] as int?;
    nama = map['nama'] as String;
    logoUrl = map['logoUrl'] as String;
    pusatPemerintahan = map['pusatPemerintahan'] as String;
    bupati = map['bupati'] as String;
    luasWilayah = (map['luasWilayah'] as num).toDouble();
    jumlahPenduduk = map['jumlahPenduduk'] as int;
    jumlahKecamatan = map['jumlahKecamatan'] as int;
    jumlahKelurahan = map['jumlahKelurahan'] as int;
    jumlahDesa = map['jumlahDesa'] as int;
    linkOfficial = map['linkOfficial'] as String;
  }

  // Mengonversi data objek ke Map untuk disimpan ke SQLite
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nama': nama,
      'logoUrl': logoUrl,
      'pusatPemerintahan': pusatPemerintahan,
      'bupati': bupati,
      'luasWilayah': luasWilayah,
      'jumlahPenduduk': jumlahPenduduk,
      'jumlahKecamatan': jumlahKecamatan,
      'jumlahKelurahan': jumlahKelurahan,
      'jumlahDesa': jumlahDesa,
      'linkOfficial': linkOfficial,
    };
  }
}