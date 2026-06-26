import 'package:dio/dio.dart';
import '../helper/api_client2.dart';
import '../model/transaksi.dart';

class TransaksiService {
  Future<List<Transaksi>> listData() async {
    final Response response = await ApiClient2().get('transaksi');

    final List data = response.data;

    List<Transaksi> result =
        data.map((json) => Transaksi.fromJson(json)).toList();

    return result;
  }

  Future<Transaksi> simpan(Transaksi transaksi) async {
    var data = transaksi.toJson();

    final Response response = await ApiClient2().post('transaksi', data);

    return Transaksi.fromJson(response.data);
  }

  Future<Transaksi> getById(String id) async {
    final Response response = await ApiClient2().get('transaksi/$id');

    return Transaksi.fromJson(response.data);
  }

  Future<Transaksi> ubah(Transaksi transaksi, String id) async {
    var data = transaksi.toJson();

    final Response response = await ApiClient2().put(
      'transaksi/$id',
      data,
    );

    return Transaksi.fromJson(response.data);
  }

  Future<Transaksi> hapus(Transaksi transaksi) async {
    final Response response = await ApiClient2().delete(
      'transaksi/${transaksi.id}',
    );

    return Transaksi.fromJson(response.data);
  }
}
