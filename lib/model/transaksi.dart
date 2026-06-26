class Transaksi {
  String? id;
  String nomorTransaksi;
  String namaPembeli;
  String judulBuku;
  String jumlah;
  String totalHarga;
  String tanggal;

  Transaksi({
    this.id,
    required this.nomorTransaksi,
    required this.namaPembeli,
    required this.judulBuku,
    required this.jumlah,
    required this.totalHarga,
    required this.tanggal,
  });

  factory Transaksi.fromJson(Map<String, dynamic> json) {
    return Transaksi(
      id: json['id'],
      nomorTransaksi: json['nomor_transaksi'],
      namaPembeli: json['nama_pembeli'],
      judulBuku: json['judul_buku'],
      jumlah: json['jumlah'],
      totalHarga: json['total_harga'],
      tanggal: json['tanggal'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "nomor_transaksi": nomorTransaksi,
      "nama_pembeli": namaPembeli,
      "judul_buku": judulBuku,
      "jumlah": jumlah,
      "total_harga": totalHarga,
      "tanggal": tanggal,
    };
  }
}
