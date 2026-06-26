import 'package:flutter/material.dart';
import '../model/kategori.dart';
import '../service/kategori_service.dart';

class KategoriUpdateForm extends StatefulWidget {
  final Kategori kategori;

  const KategoriUpdateForm({
    super.key,
    required this.kategori,
  });

  @override
  State<KategoriUpdateForm> createState() => _KategoriUpdateFormState();
}

class _KategoriUpdateFormState extends State<KategoriUpdateForm> {
  final _formKey = GlobalKey<FormState>();

  final _namaKategoriCtrl = TextEditingController();
  final _deskripsiCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();

    _namaKategoriCtrl.text = widget.kategori.namaKategori;
    _deskripsiCtrl.text = widget.kategori.deskripsi;
  }

  @override
  void dispose() {
    _namaKategoriCtrl.dispose();
    _deskripsiCtrl.dispose();
    super.dispose();
  }

  InputDecoration inputStyle(
    String label,
    IconData icon,
  ) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon),
      filled: true,
      fillColor: Colors.grey.shade50,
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

  Widget buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      decoration: inputStyle(
        label,
        icon,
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
        title: const Text(
          "Ubah Kategori",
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
                buildTextField(
                  controller: _namaKategoriCtrl,
                  label: "Nama Kategori",
                  icon: Icons.category,
                ),
                const SizedBox(height: 15),
                buildTextField(
                  controller: _deskripsiCtrl,
                  label: "Deskripsi",
                  icon: Icons.description,
                ),
                const SizedBox(height: 25),
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.save),
                    label: const Text(
                      "Simpan Perubahan",
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xff2388db),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    onPressed: () async {
                      Kategori kategori = Kategori(
                        id: widget.kategori.id,
                        namaKategori: _namaKategoriCtrl.text,
                        deskripsi: _deskripsiCtrl.text,
                      );

                      await KategoriService().ubah(
                        kategori,
                        widget.kategori.id!,
                      );

                      if (mounted) {
                        Navigator.pop(
                          context,
                          true,
                        );
                      }
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
