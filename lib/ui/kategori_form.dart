import 'package:flutter/material.dart';
import '../model/kategori.dart';
import '../service/kategori_service.dart';

class KategoriForm extends StatefulWidget {
  const KategoriForm({super.key});

  @override
  State<KategoriForm> createState() => _KategoriFormState();
}

class _KategoriFormState extends State<KategoriForm> {
  final _formKey = GlobalKey<FormState>();

  final _namaKategoriCtrl = TextEditingController();
  final _deskripsiCtrl = TextEditingController();

  @override
  void dispose() {
    _namaKategoriCtrl.dispose();
    _deskripsiCtrl.dispose();
    super.dispose();
  }

  InputDecoration fieldDecoration({
    required String label,
  }) {
    return InputDecoration(
      labelText: label,
      filled: true,
      fillColor: Colors.grey.shade50,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 16,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: BorderSide(
          color: Colors.grey.shade300,
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: const BorderSide(
          color: Color(0xff2388db),
          width: 2,
        ),
      ),
    );
  }

  Widget _fieldNamaKategori() {
    return TextFormField(
      controller: _namaKategoriCtrl,
      decoration: fieldDecoration(
        label: "Nama Kategori",
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Nama kategori wajib diisi";
        }
        return null;
      },
    );
  }

  Widget _fieldDeskripsi() {
    return TextFormField(
      controller: _deskripsiCtrl,
      maxLines: 3,
      decoration: fieldDecoration(
        label: "Deskripsi",
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Deskripsi wajib diisi";
        }
        return null;
      },
    );
  }

  Widget _tombolSimpan() {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xff2388db),
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
        onPressed: () async {
          if (_formKey.currentState!.validate()) {
            Kategori kategori = Kategori(
              namaKategori: _namaKategoriCtrl.text,
              deskripsi: _deskripsiCtrl.text,
            );

            await KategoriService().simpan(
              kategori,
            );

            if (mounted) {
              Navigator.pop(
                context,
                true,
              );
            }
          }
        },
        child: const Text(
          "Simpan Kategori",
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F7FA),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        centerTitle: true,
        title: const Text(
          "Tambah Kategori",
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.shade200,
                  blurRadius: 8,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Column(
              children: [
                _fieldNamaKategori(),
                const SizedBox(height: 15),
                _fieldDeskripsi(),
                const SizedBox(height: 25),
                _tombolSimpan(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
