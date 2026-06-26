import 'package:dio/dio.dart';
import '../helper/api_client.dart';
import '../model/buku.dart';
import '../service/buku_service.dart';

class BukuService {
  Future<List<Buku>> listData() async {
    final Response response = await ApiClient().get('buku');

    final List data = response.data;

    List<Buku> result = data.map((json) => Buku.fromJson(json)).toList();

    return result;
  }

  Future<Buku> simpan(Buku buku) async {
    var data = buku.toJson();

    final Response response = await ApiClient().post('buku', data);

    return Buku.fromJson(response.data);
  }

  Future<Buku> getById(String id) async {
    final Response response = await ApiClient().get('buku/$id');

    return Buku.fromJson(response.data);
  }

  Future<Buku> ubah(Buku buku, String id) async {
    var data = buku.toJson();

    final Response response = await ApiClient().put('buku/$id', data);

    return Buku.fromJson(response.data);
  }

  Future<Buku> hapus(Buku buku) async {
    final Response response = await ApiClient().delete('buku/${buku.id}');

    return Buku.fromJson(response.data);
  }
}
