class Kategori {
  String? id;
  String namaKategori;
  String deskripsi;

  Kategori({
    this.id,
    required this.namaKategori,
    required this.deskripsi,
  });

  factory Kategori.fromJson(Map<String, dynamic> json) {
    return Kategori(
      id: json['id'],
      namaKategori: json['nama_kategori'],
      deskripsi: json['deskripsi'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "nama_kategori": namaKategori,
      "deskripsi": deskripsi,
    };
  }
}
