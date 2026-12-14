import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import '../models/mata_kuliah.dart';

class MatakuliahController extends GetxController {
  var matakuliahList = <MataKuliah>[].obs;
  final String apiUrl = 'http://localhost:8000/api/matakuliah';

  @override
  void onInit() {
    super.onInit();
    tangkapDataMatakuliah();
  }

  Future<void> tangkapDataMatakuliah() async {
    final response = await http.get(
      Uri.parse(apiUrl),
      headers: {'Accept': 'application/json'},
    );
    if (response.statusCode == 200) {
      List<dynamic> data = json.decode(response.body);
      matakuliahList.value =
          data.map((item) => MataKuliah.fromJson(item)).toList();
    } else {
      throw Exception('Gagal Ambil Data Mata Kuliah');
    }
  }

  Future<void> simpanMatakuliah(MataKuliah mk) async {
    final response = await http.post(
      Uri.parse(apiUrl),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
      body: json.encode(mk.toJson()),
    );
    if (response.statusCode == 201 || response.statusCode == 200) {
      matakuliahList.add(MataKuliah.fromJson(json.decode(response.body)));
    } else {
      throw Exception('Gagal Simpan Mata Kuliah: ${response.body}');
    }
  }

  Future<void> ubahMatakuliah(int id, MataKuliah mk) async {
    final response = await http.put(
      Uri.parse('$apiUrl/$id'),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
      body: json.encode(mk.toJson()),
    );
    if (response.statusCode == 200) {
      final index = matakuliahList.indexWhere((m) => m.id == id);
      if (index != -1) {
        matakuliahList[index] = MataKuliah.fromJson(json.decode(response.body));
      }
    } else {
      throw Exception('Gagal Ubah Mata Kuliah: ${response.body}');
    }
  }

  Future<void> hapusMatakuliah(int id) async {
    final response = await http.delete(
      Uri.parse('$apiUrl/$id'),
      headers: {'Accept': 'application/json'},
    );
    if (response.statusCode == 204 || response.statusCode == 200) {
      matakuliahList.removeWhere((m) => m.id == id);
    } else {
      throw Exception('Gagal Hapus Mata Kuliah');
    }
  }
}