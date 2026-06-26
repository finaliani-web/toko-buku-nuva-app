import 'package:flutter/material.dart';
import '../model/buku.dart';
import '../model/kategori.dart';
import '../service/buku_service.dart';
import '../service/kategori_service.dart';

class BukuForm extends StatefulWidget {
  const BukuForm({super.key});

  @override
  State<BukuForm> createState() => _BukuFormState();
}

class _BukuFormState extends State<BukuForm> {
  final _formKey = GlobalKey<FormState>();

  final _kodeBukuCtrl = TextEditingController();
  final _judulCtrl = TextEditingController();
  final _penulisCtrl = TextEditingController();
  final _hargaCtrl = TextEditingController();
  final _stokCtrl = TextEditingController();

  List<Kategori> _listKategori = [];
  String? _selectedKategori;

  @override
  void initState() {
    super.initState();
    _loadKategori();
  }

  Future<void> _loadKategori() async {
    try {
      final data = await KategoriService().listData();

      setState(() {
        _listKategori = data;
      });
    } catch (e) {
      debugPrint("Error load kategori: $e");
    }
  }

  @override
  void dispose() {
    _kodeBukuCtrl.dispose();
    _judulCtrl.dispose();
    _penulisCtrl.dispose();
    _hargaCtrl.dispose();
    _stokCtrl.dispose();
    super.dispose();
  }

  InputDecoration customInput(String label) {
    return InputDecoration(
      labelText: label,
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(
          color: Colors.grey.shade300,
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(
          color: Color(0xff2388db),
          width: 2,
        ),
      ),
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 15,
        vertical: 15,
      ),
    );
  }

  Widget _fieldKodeBuku() {
    return TextFormField(
      controller: _kodeBukuCtrl,
      decoration: customInput("Kode Buku"),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Kode Buku wajib diisi";
        }
        return null;
      },
    );
  }

  Widget _fieldKategori() {
    return DropdownButtonFormField<String>(
      value: _selectedKategori,
      decoration: customInput("Kategori"),
      items: _listKategori.map((kategori) {
        return DropdownMenuItem<String>(
          value: kategori.namaKategori,
          child: Text(kategori.namaKategori),
        );
      }).toList(),
      onChanged: (value) {
        setState(() {
          _selectedKategori = value;
        });
      },
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Kategori wajib dipilih";
        }
        return null;
      },
    );
  }

  Widget _fieldJudul() {
    return TextFormField(
      controller: _judulCtrl,
      decoration: customInput("Judul Buku"),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Judul Buku wajib diisi";
        }
        return null;
      },
    );
  }

  Widget _fieldPenulis() {
    return TextFormField(
      controller: _penulisCtrl,
      decoration: customInput("Penulis"),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Penulis wajib diisi";
        }
        return null;
      },
    );
  }

  Widget _fieldHarga() {
    return TextFormField(
      controller: _hargaCtrl,
      keyboardType: TextInputType.number,
      decoration: customInput("Harga"),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Harga wajib diisi";
        }
        return null;
      },
    );
  }

  Widget _fieldStok() {
    return TextFormField(
      controller: _stokCtrl,
      keyboardType: TextInputType.number,
      decoration: customInput("Stok"),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Stok wajib diisi";
        }
        return null;
      },
    );
  }

  Widget _tombolSimpan() {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xff2388db),
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        onPressed: () async {
          if (!_formKey.currentState!.validate()) {
            return;
          }

          Buku buku = Buku(
            kodeBuku: _kodeBukuCtrl.text,
            kategori: _selectedKategori ?? "",
            judul: _judulCtrl.text,
            penulis: _penulisCtrl.text,
            harga: _hargaCtrl.text,
            stok: _stokCtrl.text,
          );

          await BukuService().simpan(buku);

          if (mounted) {
            Navigator.pop(context, true);
          }
        },
        child: const Text(
          "SIMPAN DATA BUKU",
          style: TextStyle(
            fontWeight: FontWeight.bold,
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
        title: const Text(
          "Tambah Buku",
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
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
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                _fieldKodeBuku(),
                const SizedBox(height: 15),
                _fieldKategori(),
                const SizedBox(height: 15),
                _fieldJudul(),
                const SizedBox(height: 15),
                _fieldPenulis(),
                const SizedBox(height: 15),
                _fieldHarga(),
                const SizedBox(height: 15),
                _fieldStok(),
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
