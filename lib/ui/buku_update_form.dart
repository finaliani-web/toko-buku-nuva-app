import 'package:flutter/material.dart';
import '../model/buku.dart';
import '../service/buku_service.dart';

class BukuUpdateForm extends StatefulWidget {
  final Buku buku;

  const BukuUpdateForm({
    super.key,
    required this.buku,
  });

  @override
  State<BukuUpdateForm> createState() => _BukuUpdateFormState();
}

class _BukuUpdateFormState extends State<BukuUpdateForm> {
  final _formKey = GlobalKey<FormState>();

  final _kodeBukuCtrl = TextEditingController();
  final _kategoriCtrl = TextEditingController();
  final _judulCtrl = TextEditingController();
  final _penulisCtrl = TextEditingController();
  final _hargaCtrl = TextEditingController();
  final _stokCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();

    _kodeBukuCtrl.text = widget.buku.kodeBuku;
    _kategoriCtrl.text = widget.buku.kategori;
    _judulCtrl.text = widget.buku.judul;
    _penulisCtrl.text = widget.buku.penulis;
    _hargaCtrl.text = widget.buku.harga;
    _stokCtrl.text = widget.buku.stok;
  }

  @override
  void dispose() {
    _kodeBukuCtrl.dispose();
    _kategoriCtrl.dispose();
    _judulCtrl.dispose();
    _penulisCtrl.dispose();
    _hargaCtrl.dispose();
    _stokCtrl.dispose();
    super.dispose();
  }

  InputDecoration inputStyle(String label) {
    return InputDecoration(
      labelText: label,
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
    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      decoration: inputStyle(label),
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
          "Ubah Buku",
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
                  controller: _kodeBukuCtrl,
                  label: "Kode Buku",
                ),
                const SizedBox(height: 15),
                buildTextField(
                  controller: _kategoriCtrl,
                  label: "Kategori",
                ),
                const SizedBox(height: 15),
                buildTextField(
                  controller: _judulCtrl,
                  label: "Judul Buku",
                ),
                const SizedBox(height: 15),
                buildTextField(
                  controller: _penulisCtrl,
                  label: "Penulis",
                ),
                const SizedBox(height: 15),
                buildTextField(
                  controller: _hargaCtrl,
                  label: "Harga",
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: 15),
                buildTextField(
                  controller: _stokCtrl,
                  label: "Stok",
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: 25),
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xff2388db),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    onPressed: () async {
                      Buku buku = Buku(
                        id: widget.buku.id,
                        kodeBuku: _kodeBukuCtrl.text,
                        kategori: _kategoriCtrl.text,
                        judul: _judulCtrl.text,
                        penulis: _penulisCtrl.text,
                        harga: _hargaCtrl.text,
                        stok: _stokCtrl.text,
                      );

                      await BukuService().ubah(
                        buku,
                        widget.buku.id!,
                      );

                      if (mounted) {
                        Navigator.pop(
                          context,
                          true,
                        );
                      }
                    },
                    child: const Text(
                      "Simpan Perubahan",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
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
