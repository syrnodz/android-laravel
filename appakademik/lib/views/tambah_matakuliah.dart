import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/matakuliah_controller.dart';
import '../models/mata_kuliah.dart';

class TambahMatakuliahView extends StatelessWidget {
  final MatakuliahController controller = Get.find();
  final TextEditingController kodeController = TextEditingController();
  final TextEditingController namaMkController = TextEditingController();
  final TextEditingController sksController = TextEditingController();
  final TextEditingController semesterController = TextEditingController();

  TambahMatakuliahView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tambah Mata Kuliah")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: kodeController,
              decoration: const InputDecoration(labelText: "Kode Mata Kuliah"),
            ),
            TextField(
              controller: namaMkController,
              decoration: const InputDecoration(labelText: "Nama Mata Kuliah"),
            ),
            TextField(
              controller: sksController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: "Jumlah SKS"),
            ),
            TextField(
              controller: semesterController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: "Semester"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                final mk = MataKuliah(
                  kode: kodeController.text,
                  matakuliah: namaMkController.text,
                  sks: int.tryParse(sksController.text) ?? 0,
                  semester: int.tryParse(semesterController.text) ?? 1,
                );
                controller.simpanMatakuliah(mk);
                Get.back();
              },
              child: const Text("Simpan"),
            ),
          ],
        ),
      ),
    );
  }
}