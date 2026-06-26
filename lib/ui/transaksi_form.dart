import 'package:flutter/material.dart';
import '../model/transaksi.dart';
import '../model/buku.dart';
import '../service/buku_service.dart';
import '../service/transaksi_service.dart';

class TransaksiForm extends StatefulWidget {
  const TransaksiForm({super.key});

  @override
  State<TransaksiForm> createState() => _TransaksiFormState();
}

class _TransaksiFormState extends State<TransaksiForm> {
  final _formKey = GlobalKey<FormState>();

  List<Buku> _listBuku = [];
  Buku? _selectedBuku;

  final _nomorTransaksiCtrl = TextEditingController();
  final _namaPembeliCtrl = TextEditingController();
  final _jumlahCtrl = TextEditingController();
  final _totalHargaCtrl = TextEditingController();
  final _tanggalCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadBuku();

    final now = DateTime.now();
    _tanggalCtrl.text = "${now.day.toString().padLeft(2, '0')}-"
        "${now.month.toString().padLeft(2, '0')}-"
        "${now.year}";
  }

  void _loadBuku() async {
    final data = await BukuService().listData();

    setState(() {
      _listBuku = data;
    });
  }

  Future<void> _pilihTanggal() async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );

    if (picked != null) {
      setState(() {
        _tanggalCtrl.text = "${picked.day.toString().padLeft(2, '0')}-"
            "${picked.month.toString().padLeft(2, '0')}-"
            "${picked.year}";
      });
    }
  }

  void _hitungTotal() {
    if (_selectedBuku != null && _jumlahCtrl.text.isNotEmpty) {
      int harga = int.tryParse(_selectedBuku!.harga) ?? 0;
      int jumlah = int.tryParse(_jumlahCtrl.text) ?? 0;

      int total = harga * jumlah;

      _totalHargaCtrl.text = total.toString();
    }
  }

  InputDecoration inputStyle(
    String label, {
    Widget? suffixIcon,
  }) {
    return InputDecoration(
      labelText: label,
      suffixIcon: suffixIcon,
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

  Widget _fieldNomorTransaksi() {
    return TextFormField(
      controller: _nomorTransaksiCtrl,
      decoration: inputStyle("Nomor Transaksi"),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Nomor transaksi wajib diisi";
        }
        return null;
      },
    );
  }

  Widget _fieldNamaPembeli() {
    return TextFormField(
      controller: _namaPembeliCtrl,
      decoration: inputStyle("Nama Pembeli"),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Nama pembeli wajib diisi";
        }
        return null;
      },
    );
  }

  Widget _fieldJudulBuku() {
    return DropdownButtonFormField<Buku>(
      value: _selectedBuku,
      isExpanded: true,
      decoration: inputStyle("Pilih Buku"),
      items: _listBuku.map((buku) {
        return DropdownMenuItem<Buku>(
          value: buku,
          child: Text(
            buku.judul,
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
          ),
        );
      }).toList(),
      onChanged: (value) {
        setState(() {
          _selectedBuku = value;
        });

        _hitungTotal();
      },
      validator: (value) {
        if (value == null) {
          return "Pilih buku terlebih dahulu";
        }
        return null;
      },
    );
  }

  Widget _fieldJumlah() {
    return TextFormField(
      controller: _jumlahCtrl,
      keyboardType: TextInputType.number,
      decoration: inputStyle("Jumlah Buku"),
      onChanged: (value) {
        _hitungTotal();
      },
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Jumlah wajib diisi";
        }
        return null;
      },
    );
  }

  Widget _fieldTotalHarga() {
    return TextFormField(
      controller: _totalHargaCtrl,
      readOnly: true,
      decoration: inputStyle("Total Harga"),
    );
  }

  Widget _fieldTanggal() {
    return TextFormField(
      controller: _tanggalCtrl,
      readOnly: true,
      onTap: _pilihTanggal,
      decoration: inputStyle(
        "Tanggal",
        suffixIcon: IconButton(
          icon: const Icon(Icons.calendar_today),
          onPressed: _pilihTanggal,
        ),
      ),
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
            Transaksi transaksi = Transaksi(
              nomorTransaksi: _nomorTransaksiCtrl.text,
              namaPembeli: _namaPembeliCtrl.text,
              judulBuku: _selectedBuku!.judul,
              jumlah: _jumlahCtrl.text,
              totalHarga: _totalHargaCtrl.text,
              tanggal: _tanggalCtrl.text,
            );

            await TransaksiService().simpan(
              transaksi,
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
          "Simpan Transaksi",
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
          "Tambah Transaksi",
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
                _fieldNomorTransaksi(),
                const SizedBox(height: 12),
                _fieldNamaPembeli(),
                const SizedBox(height: 12),
                _fieldJudulBuku(),
                const SizedBox(height: 12),
                _fieldJumlah(),
                const SizedBox(height: 12),
                _fieldTotalHarga(),
                const SizedBox(height: 12),
                _fieldTanggal(),
                const SizedBox(height: 24),
                _tombolSimpan(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
