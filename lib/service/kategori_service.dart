import 'package:dio/dio.dart';
import '../helper/api_client.dart';
import '../helper/api_client2.dart';
import '../model/kategori.dart';

class KategoriService {
  Future<List<Kategori>> listData() async {
    final Response response = await ApiClient2().get('kategori');

    final List data = response.data;

    List<Kategori> result =
        data.map((json) => Kategori.fromJson(json)).toList();

    return result;
  }

  Future<Kategori> simpan(Kategori kategori) async {
    var data = kategori.toJson();

    final Response response = await ApiClient2().post('kategori', data);

    return Kategori.fromJson(response.data);
  }

  Future<Kategori> getById(String id) async {
    final Response response = await ApiClient2().get('kategori/$id');

    return Kategori.fromJson(response.data);
  }

  Future<Kategori> ubah(Kategori kategori, String id) async {
    var data = kategori.toJson();

    final Response response = await ApiClient2().put('kategori/$id', data);

    return Kategori.fromJson(response.data);
  }

  Future<Kategori> hapus(Kategori kategori) async {
    final Response response =
        await ApiClient2().delete('kategori/${kategori.id}');

    return Kategori.fromJson(response.data);
  }
}
