import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import '../controllers/mahasiswa_controller.dart';
import '../controllers/matakuliah_controller.dart';

class CetakLaporanView extends StatelessWidget {
  final MahasiswaController mhsController = Get.put(MahasiswaController());
  final MatakuliahController mkController = Get.put(MatakuliahController());

  CetakLaporanView({super.key});

  Future<Uint8List> _buatDokumenPdf() async {
    await mhsController.tangkapDataMahasiswa();
    await mkController.tangkapDataMatakuliah();

    final pdf = pw.Document();

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        build: (pw.Context context) => [
          pw.Header(
            level: 0,
            child: pw.Text(
              'LAPORAN DATA AKADEMIK',
              style: pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold),
            ),
          ),
          pw.SizedBox(height: 10),
          pw.Text(
            '1. Daftar Mahasiswa',
            style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold),
          ),
          pw.SizedBox(height: 6),
          pw.TableHelper.fromTextArray(
            headers: ['No', 'NPM', 'Nama', 'Jenis Kelamin', 'Email'],
            data: List.generate(mhsController.mahasiswaList.length, (i) {
              final m = mhsController.mahasiswaList[i];
              return ['${i + 1}', m.npm, m.nama, m.sex, m.email];
            }),
          ),
          pw.SizedBox(height: 20),
          pw.Text(
            '2. Daftar Mata Kuliah',
            style: pw.TextStyle(fontSize: 14, fontWeight: pw.FontWeight.bold),
          ),
          pw.SizedBox(height: 6),
          pw.TableHelper.fromTextArray(
            headers: ['No', 'Kode', 'Mata Kuliah', 'SKS', 'Semester'],
            data: List.generate(mkController.matakuliahList.length, (i) {
              final mk = mkController.matakuliahList[i];
              return [
                '${i + 1}',
                mk.kode,
                mk.matakuliah,
                mk.sks.toString(),
                mk.semester.toString(),
              ];
            }),
          ),
        ],
      ),
    );

    return pdf.save();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Laporan Akademik (PDF)")),
      body: PdfPreview(
        build: (format) => _buatDokumenPdf(),
        pdfFileName: 'laporan_akademik.pdf',
      ),
    );
  }
}