import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/matakuliah_controller.dart';
import 'tambah_matakuliah.dart';
import 'ubah_matakuliah.dart';

class MataKuliahView extends StatelessWidget {
  final MatakuliahController controller = Get.put(MatakuliahController());

  MataKuliahView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Data Mata Kuliah")),
      body: Column(
        children: [
          Expanded(
            child: Obx(() {
              if (controller.matakuliahList.isEmpty) {
                return const Center(child: Text("Tidak ada data mata kuliah"));
              }
              return ListView.builder(
                itemCount: controller.matakuliahList.length,
                itemBuilder: (context, index) {
                  final mk = controller.matakuliahList[index];
                  return Card(
                    margin: const EdgeInsets.all(10),
                    elevation: 4,
                    child: ListTile(
                      leading: CircleAvatar(
                        child: Text(mk.sks.toString()),
                      ),
                      title: Text(
                        mk.matakuliah,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text(
                        "Kode: ${mk.kode} | SKS: ${mk.sks} | Semester: ${mk.semester}",
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.edit),
                            onPressed: () {
                              Get.to(() => EditMatakuliahView(mataKuliah: mk));
                            },
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete),
                            onPressed: () {
                              controller.hapusMatakuliah(mk.id!);
                            },
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            }),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 16.0),
            child: ElevatedButton(
              onPressed: () {
                Get.to(() => TambahMatakuliahView());
              },
              child: const Text("Tambah Mata Kuliah"),
            ),
          ),
        ],
      ),
    );
  }
}