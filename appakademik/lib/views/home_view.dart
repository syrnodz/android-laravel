import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'mahasiswa_view01.dart';
import 'matakuliah_view.dart';
import 'cetak_laporan_view.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Sistem Informasi Akademik")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Card(
              elevation: 4,
              child: ListTile(
                leading: const Icon(Icons.people, size: 36, color: Colors.blue),
                title: const Text("Data Mahasiswa",
                    style: TextStyle(fontWeight: FontWeight.bold)),
                subtitle: const Text("Kelola CRUD data mahasiswa"),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () => Get.to(() => MahasiswaView()),
              ),
            ),
            const SizedBox(height: 12),
            Card(
              elevation: 4,
              child: ListTile(
                leading: const Icon(Icons.book, size: 36, color: Colors.green),
                title: const Text("Data Mata Kuliah",
                    style: TextStyle(fontWeight: FontWeight.bold)),
                subtitle: const Text("Kelola CRUD data mata kuliah"),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () => Get.to(() => MataKuliahView()),
              ),
            ),
            const SizedBox(height: 12),
            Card(
              elevation: 4,
              child: ListTile(
                leading: const Icon(Icons.picture_as_pdf,
                    size: 36, color: Colors.red),
                title: const Text("Cetak Laporan PDF",
                    style: TextStyle(fontWeight: FontWeight.bold)),
                subtitle: const Text("Preview & unduh laporan akademik"),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () => Get.to(() => CetakLaporanView()),
              ),
            ),
          ],
        ),
      ),
    );
  }
}