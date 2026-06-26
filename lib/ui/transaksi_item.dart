import 'package:flutter/material.dart';
import '../model/transaksi.dart';
import 'transaksi_detail.dart';

class TransaksiItem extends StatelessWidget {
  final Transaksi transaksi;

  const TransaksiItem({
    super.key,
    required this.transaksi,
  });

  @override
  Widget build(BuildContext context) {
    print("BUILD ITEM: ${transaksi.nomorTransaksi}");
    return GestureDetector(
      child: Card(
        child: ListTile(
          title: Text(transaksi.nomorTransaksi),
          subtitle: Text(transaksi.namaPembeli),
        ),
      ),
      onTap: () async {
        print("DATA TRANSAKSI DIKLIK");

        try {
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => TransaksiDetail(
                transaksi: transaksi,
              ),
            ),
          );
        } catch (e) {
          print("ERROR DETAIL = $e");
        }
      },
    );
  }
}
