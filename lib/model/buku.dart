class Buku {
  String? id;
  String kodeBuku;
  String kategori;
  String judul;
  String penulis;
  String harga;
  String stok;

  Buku({
    this.id,
    required this.kodeBuku,
    required this.kategori,
    required this.judul,
    required this.penulis,
    required this.harga,
    required this.stok,
  });

  factory Buku.fromJson(Map<String, dynamic> json) {
    return Buku(
      id: json['id'],
      kodeBuku: json['kode_buku'],
      kategori: json['kategori'],
      judul: json['judul'],
      penulis: json['penulis'],
      harga: json['harga'],
      stok: json['stok'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "kode_buku": kodeBuku,
      "kategori": kategori,
      "judul": judul,
      "penulis": penulis,
      "harga": harga,
      "stok": stok,
    };
  }
}
