import 'package:flutter/material.dart';
import '../model/transaksi.dart';
import '../model/buku.dart';
import '../service/transaksi_service.dart';
import '../service/buku_service.dart';

class TransaksiUpdateForm extends StatefulWidget {
  final Transaksi transaksi;

  const TransaksiUpdateForm({
    super.key,
    required this.transaksi,
  });

  @override
  State<TransaksiUpdateForm> createState() => _TransaksiUpdateFormState();
}

class _TransaksiUpdateFormState extends State<TransaksiUpdateForm> {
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

    _nomorTransaksiCtrl.text = widget.transaksi.nomorTransaksi;
    _namaPembeliCtrl.text = widget.transaksi.namaPembeli;
    _jumlahCtrl.text = widget.transaksi.jumlah;
    _totalHargaCtrl.text = widget.transaksi.totalHarga;
    _tanggalCtrl.text = widget.transaksi.tanggal;

    _loadBuku();
  }

  @override
  void dispose() {
    _nomorTransaksiCtrl.dispose();
    _namaPembeliCtrl.dispose();
    _jumlahCtrl.dispose();
    _totalHargaCtrl.dispose();
    _tanggalCtrl.dispose();
    super.dispose();
  }

  void _loadBuku() async {
    final data = await BukuService().listData();

    Buku? bukuTerpilih;

    try {
      bukuTerpilih = data.firstWhere(
        (buku) => buku.judul == widget.transaksi.judulBuku,
      );
    } catch (_) {
      bukuTerpilih = null;
    }

    setState(() {
      _listBuku = data;
      _selectedBuku = bukuTerpilih;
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

  Widget buildTextField({
    required TextEditingController controller,
    required String label,
    TextInputType keyboardType = TextInputType.text,
    bool readOnly = false,
    VoidCallback? onTap,
    Widget? suffixIcon,
    ValueChanged<String>? onChanged,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      readOnly: readOnly,
      onTap: onTap,
      onChanged: onChanged,
      decoration: inputStyle(
        label,
        suffixIcon: suffixIcon,
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "$label wajib diisi";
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
              id: widget.transaksi.id,
              nomorTransaksi: _nomorTransaksiCtrl.text,
              namaPembeli: _namaPembeliCtrl.text,
              judulBuku: _selectedBuku!.judul,
              jumlah: _jumlahCtrl.text,
              totalHarga: _totalHargaCtrl.text,
              tanggal: _tanggalCtrl.text,
            );

            await TransaksiService().ubah(
              transaksi,
              widget.transaksi.id!,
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
          "Simpan Perubahan",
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
          "Ubah Transaksi",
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
                  controller: _nomorTransaksiCtrl,
                  label: "Nomor Transaksi",
                ),
                const SizedBox(height: 12),
                buildTextField(
                  controller: _namaPembeliCtrl,
                  label: "Nama Pembeli",
                ),
                const SizedBox(height: 12),
                _fieldJudulBuku(),
                const SizedBox(height: 12),
                buildTextField(
                  controller: _jumlahCtrl,
                  label: "Jumlah Buku",
                  keyboardType: TextInputType.number,
                  onChanged: (value) {
                    _hitungTotal();
                  },
                ),
                const SizedBox(height: 12),
                buildTextField(
                  controller: _totalHargaCtrl,
                  label: "Total Harga",
                  readOnly: true,
                ),
                const SizedBox(height: 12),
                buildTextField(
                  controller: _tanggalCtrl,
                  label: "Tanggal",
                  readOnly: true,
                  onTap: _pilihTanggal,
                  suffixIcon: IconButton(
                    icon: const Icon(Icons.calendar_today),
                    onPressed: _pilihTanggal,
                  ),
                ),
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
