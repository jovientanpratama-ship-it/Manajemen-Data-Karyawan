import 'package:flutter/material.dart';
import 'package:project_jopin_dan_firman/displayDataCRUD/karyawan_model.dart';

void main() {
  runApp(const DataCRUD());
}

class DataCRUD extends StatelessWidget {
  const DataCRUD({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Data Karyawan",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
        ),
        useMaterial3: true,
      ),
      home: DataKaryawan(),
    );
  }
}

//HALAMAN DATA KARYAWAN
class DataKaryawan extends StatefulWidget {
  const DataKaryawan({super.key});

  @override
  State<DataKaryawan> createState() => _DataKaryawanState();
}

class _DataKaryawanState extends State<DataKaryawan> {
  final formKey = GlobalKey<FormState>();

  //Menyimpan data karyawan sementara
  final List<Karyawan> daftarKaryawan = [];

  //controller
  final TextEditingController ctrlNama = TextEditingController();
  final TextEditingController ctrlJenisKelamin = TextEditingController();
  final TextEditingController ctrlTanggalLahir = TextEditingController();
  final TextEditingController ctrlNoTelepon = TextEditingController();
  final TextEditingController ctrlAlamat = TextEditingController();

  @override
  void dispose() {
    //dispose controller
    ctrlNama.dispose();
    ctrlJenisKelamin.dispose();
    ctrlTanggalLahir.dispose();
    ctrlNoTelepon.dispose();
    ctrlAlamat.dispose();
    super.dispose();
  }

  //fungsi membersihkan form
  void resetForm() {
    ctrlNama.clear();
    ctrlJenisKelamin.clear();
    ctrlTanggalLahir.clear();
    ctrlNoTelepon.clear();
    ctrlAlamat.clear();

  }

  //create dan update
  void tampilForm(int? index) {
    resetForm();

    //jika index ada, berarti update
    if (index != null) {
      final karyawan = daftarKaryawan[index];
      ctrlNama.text = karyawan.nama;
      ctrlJenisKelamin.text = karyawan.jeniskelamin;
      ctrlTanggalLahir.text = karyawan.tanggallahir;
      ctrlNoTelepon.text = karyawan.notelepon;
      ctrlAlamat.text = karyawan.alamat;
    }

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(index == null ? 'Tambah Data Karyawan' : 'Edit Data Karyawan'),
          content: SingleChildScrollView(
            child: Form(
              key: formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  //5 Form Field
                  TextFormField(
                    controller: ctrlNama,
                    decoration: InputDecoration(
                      labelText: 'Nama',
                      prefixIcon: Icon(Icons.person),
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Nama Tidak Boleh Kosong';
                      }
                      return null;
                    },
                  ),
                  TextFormField(
                    controller: ctrlJenisKelamin,
                    decoration: InputDecoration(
                      labelText: 'Jenis Kelamin',
                      prefixIcon: Icon(Icons.person),
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Jenis Kelamin Tidak Boleh Kosong';
                      }
                      return null;
                    },
                  ),
                  TextFormField(
                    controller: ctrlTanggalLahir,
                    decoration: InputDecoration(
                      labelText: 'Tanggal Lahir',
                      prefixIcon: Icon(Icons.calendar_today),
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Tanggal Lahir Tidak Boleh Kosong';
                      }
                      return null;
                    },
                  ),
                  TextFormField(
                    controller: ctrlNoTelepon,
                    decoration: InputDecoration(
                      labelText: 'No Telepon',
                      prefixIcon: Icon(Icons.phone),
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'No Telepon Tidak Boleh Kosong';
                      }
                      return null;
                    },
                  ),
                  TextFormField(
                    controller: ctrlAlamat,
                    maxLines: 3,
                    decoration: InputDecoration(
                      labelText: 'Alamat',
                      prefixIcon: Icon(Icons.location_on),
                      border: OutlineInputBorder(),
                      alignLabelWithHint: true,
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Alamat Tidak Boleh Kosong';
                      }
                      return null;
                    },
                  ),
                ],
              ),
            ),
          ),
          actions: [
            ElevatedButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: Text('batal'),
            ),
            ElevatedButton(
              onPressed: () {
                // validasi form

                if (!formKey.currentState!.validate()) {
                  return;
                }

                setState(() {
                  final karyawanBaru = Karyawan(
                    nama: ctrlNama.text.trim(),
                    jeniskelamin: ctrlJenisKelamin.text.trim(),
                    tanggallahir: ctrlTanggalLahir.text.trim(),
                    notelepon: ctrlNoTelepon.text.trim(),
                    alamat: ctrlAlamat.text.trim(),
                  );

                  if (index == null) {
                    daftarKaryawan.add(karyawanBaru);
                  } else {
                    // Ubah Data (UPDATE)
                    daftarKaryawan[index] = karyawanBaru;
                  }
                });

                Navigator.pop(dialogContext);
              },
              child: Text('simpan'),
            ),
          ],
        );
      },
    );
  }

  //Delete data
  void hapusData(int index) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text('Hapus Data'),
          content: Text('Apakah Anda yakin ingin menghapus data ini'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: Text('Batal'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 42, 115, 199),
                foregroundColor: const Color.fromARGB(255, 255, 255, 255),
              ),
              onPressed: () {
                setState(() {
                  daftarKaryawan.removeAt(index);
                });
                Navigator.pop(dialogContext);
              },
              child: Text('Hapus'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Data Karyawan')),
      body: daftarKaryawan.isEmpty
          ? Center(child: Text('Tidak ada data karyawan'))
          : ListView.builder(
              padding: EdgeInsets.all(8),
              itemCount: daftarKaryawan.length,
              itemBuilder: (context, index) {
                final karyawan = daftarKaryawan[index];
                return Card(
                  margin: EdgeInsets.only(bottom: 12),
                  elevation: 3,
                  child: Padding(
                    padding: EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            CircleAvatar(child: Icon(Icons.person)),
                            SizedBox(width: 12),
                            Expanded(child: Text(karyawan.nama)),
                            IconButton(
                              tooltip: 'Edit',
                              onPressed: () {
                                tampilForm(index);
                              },
                              icon: Icon(
                                Icons.edit,
                                color: Colors.green,
                              ),
                            ),
                            IconButton(
                              tooltip: 'Hapus',
                              onPressed: () {
                                hapusData(index);
                              },
                              icon: Icon(Icons.delete, color: Colors.red),
                            ),
                          ],
                        ),
                        Divider(),
                        _itemDetail('Jenis Kelamin', karyawan.jeniskelamin),
                        _itemDetail('Tanggal Lahir', karyawan.tanggallahir),
                        _itemDetail('No. Telepon', karyawan.notelepon),
                      ],
                    ),
                  ),
                );
              },
            ),
      //Tpmbol Tambah Data
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => tampilForm(null),
        label: Text('Tambah Data'),
        icon: Icon(Icons.add),
      ),
    );
  }
}

//Widget Menampilkan detail data siswa
Widget _itemDetail(String label, String value) {
  return Padding(
    padding: EdgeInsetsDirectional.symmetric(vertical: 4),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(width: 75, child: Text('$label:')),
        Expanded(child: Text(value)),
      ],
    ),
  );
}


