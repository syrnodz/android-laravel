import 'package:flutter/material.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import '../models/jadwal.dart';
import '../controllers/jadwal_controller.dart';

class JadwalPage extends StatefulWidget {
  const JadwalPage({super.key});

  @override
  State<JadwalPage> createState() => _JadwalPageState();
}

class _JadwalPageState extends State<JadwalPage> {
  final JadwalService _service = JadwalService();
  List<Jadwal> _jadwalList = [];

  @override
  void initState() {
    super.initState();
    _fetchJadwal();
  }

  Future<void> _fetchJadwal() async {
    List<Jadwal> jadwalList = await _service.getJadwal();
    if (!mounted) return;
    setState(() {
      _jadwalList = jadwalList;
    });
  }

  Future<void> _generatePdf(List<Jadwal> jadwals) async {
    final pdf = pw.Document();

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        build: (pw.Context context) => [
          pw.Text(
            'Laporan Jadwal Kuliah',
            style: pw.TextStyle(fontSize: 22, fontWeight: pw.FontWeight.bold),
          ),
          pw.SizedBox(height: 16),
          pw.TableHelper.fromTextArray(
            headers: ['No', 'Nama Mata Kuliah', 'Tanggal', 'Jam', 'Ruangan'],
            data: List.generate(jadwals.length, (i) {
              final j = jadwals[i];
              return [
                '${i + 1}',
                j.namaMatakuliah,
                j.tanggal,
                j.jam,
                j.ruangan,
              ];
            }),
          ),
        ],
      ),
    );

    await Printing.layoutPdf(
      name: 'laporan_jadwal.pdf',
      onLayout: (PdfPageFormat format) async => pdf.save(),
    );
  }

  void _showForm(BuildContext context, {Jadwal? jadwal}) {
    final isEdit = jadwal != null;
    final namaMatakuliahController =
        TextEditingController(text: isEdit ? jadwal.namaMatakuliah : '');
    final tanggalController =
        TextEditingController(text: isEdit ? jadwal.tanggal : '');
    final jamController = TextEditingController(text: isEdit ? jadwal.jam : '');
    final ruanganController =
        TextEditingController(text: isEdit ? jadwal.ruangan : '');

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (sheetContext) {
        return Padding(
          padding: EdgeInsets.only(
            left: 16,
            right: 16,
            top: 16,
            bottom: MediaQuery.of(sheetContext).viewInsets.bottom + 16,
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: namaMatakuliahController,
                  decoration:
                      const InputDecoration(labelText: 'Nama Mata Kuliah'),
                ),
                TextField(
                  controller: tanggalController,
                  decoration:
                      const InputDecoration(labelText: 'Tanggal (YYYY-MM-DD)'),
                ),
                TextField(
                  controller: jamController,
                  decoration: const InputDecoration(labelText: 'Jam'),
                ),
                TextField(
                  controller: ruanganController,
                  decoration: const InputDecoration(labelText: 'Ruangan'),
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  child: Text(isEdit ? 'Update' : 'Simpan'),
                  onPressed: () {
                    final newJadwal = Jadwal(
                      id: isEdit ? jadwal.id : null,
                      namaMatakuliah: namaMatakuliahController.text,
                      tanggal: tanggalController.text,
                      jam: jamController.text,
                      ruangan: ruanganController.text,
                    );

                    final action = isEdit
                        ? _service.updateJadwal(jadwal.id!, newJadwal)
                        : _service.createJadwal(newJadwal);

                    action.then((_) {
                      _fetchJadwal();
                      if (sheetContext.mounted) {
                        Navigator.pop(sheetContext);
                      }
                    });
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _deleteJadwal(int id) {
    _service.deleteJadwal(id).then((_) {
      _fetchJadwal();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Jadwal'),
        actions: [
          IconButton(
            icon: const Icon(Icons.print),
            tooltip: 'Cetak PDF Jadwal',
            onPressed: () async {
              if (_jadwalList.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Data jadwal masih kosong')),
                );
                return;
              }
              await _generatePdf(_jadwalList);
            },
          ),
        ],
      ),
      body: _jadwalList.isEmpty
          ? const Center(child: Text('Belum ada data jadwal'))
          : ListView.builder(
              itemCount: _jadwalList.length,
              itemBuilder: (context, index) {
                final jadwal = _jadwalList[index];
                return ListTile(
                  title: Text(jadwal.namaMatakuliah),
                  subtitle: Text(
                    '${jadwal.tanggal} - ${jadwal.jam}\n(${jadwal.ruangan})',
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit),
                        onPressed: () => _showForm(context, jadwal: jadwal),
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete),
                        onPressed: () => _deleteJadwal(jadwal.id!),
                      ),
                    ],
                  ),
                  onTap: () => _showForm(context, jadwal: jadwal),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () => _showForm(context),
      ),
    );
  }
}