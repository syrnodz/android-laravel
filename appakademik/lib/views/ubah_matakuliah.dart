import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/matakuliah_controller.dart';
import '../models/mata_kuliah.dart';

class EditMatakuliahView extends StatefulWidget {
  final MataKuliah mataKuliah;
  const EditMatakuliahView({super.key, required this.mataKuliah});

  @override
  State<EditMatakuliahView> createState() => _EditMatakuliahViewState();
}

class _EditMatakuliahViewState extends State<EditMatakuliahView> {
  final MatakuliahController controller = Get.find();
  final TextEditingController kodeController = TextEditingController();
  final TextEditingController namaMkController = TextEditingController();
  final TextEditingController sksController = TextEditingController();
  final TextEditingController semesterController = TextEditingController();

  @override
  void initState() {
    super.initState();
    kodeController.text = widget.mataKuliah.kode;
    namaMkController.text = widget.mataKuliah.matakuliah;
    sksController.text = widget.mataKuliah.sks.toString();
    semesterController.text = widget.mataKuliah.semester.toString();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Edit Mata Kuliah")),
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
                final updatedMk = MataKuliah(
                  id: widget.mataKuliah.id,
                  kode: kodeController.text,
                  matakuliah: namaMkController.text,
                  sks: int.tryParse(sksController.text) ?? 0,
                  semester: int.tryParse(semesterController.text) ?? 1,
                );
                controller.ubahMatakuliah(widget.mataKuliah.id!, updatedMk);
                Get.back();
              },
              child: const Text("Simpan Perubahan"),
            ),
          ],
        ),
      ),
    );
  }
}