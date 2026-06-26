import 'package:flutter/material.dart';
import '../model/kategori.dart';
import 'kategori_detail.dart';

class KategoriItem extends StatelessWidget {
  final Kategori kategori;

  const KategoriItem({
    super.key,
    required this.kategori,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      child: Card(
        child: ListTile(
          title: Text(kategori.namaKategori),
          subtitle: Text(kategori.deskripsi),
        ),
      ),
      onTap: () async {
        final result = await Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => KategoriDetail(
              kategori: kategori,
            ),
          ),
        );

        if (result == true) {
          Navigator.pop(context, true);
        }
      },
    );
  }
}
