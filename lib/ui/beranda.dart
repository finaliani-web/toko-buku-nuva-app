import 'package:flutter/material.dart';
import '../widget/sidebar.dart';
import '../service/buku_service.dart';
import '../service/kategori_service.dart';
import '../service/transaksi_service.dart';
import 'buku_page.dart';
import 'kategori_page.dart';
import 'transaksi_page.dart';

class Beranda extends StatefulWidget {
  const Beranda({super.key});

  @override
  State<Beranda> createState() => _BerandaState();
}

class _BerandaState extends State<Beranda> {
  int totalBuku = 0;
  int totalKategori = 0;
  int totalTransaksi = 0;

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    try {
      final buku = await BukuService().listData();
      final kategori = await KategoriService().listData();
      final transaksi = await TransaksiService().listData();

      setState(() {
        totalBuku = buku.length;
        totalKategori = kategori.length;
        totalTransaksi = transaksi.length;
      });
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  Widget buildStatCard({
    required String title,
    required String total,
    required Color color,
  }) {
    return Expanded(
      child: Container(
        height: 100,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: color.withOpacity(0.3),
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              total,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              title,
              style: TextStyle(
                color: Colors.grey.shade600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildMenuCard({
    required String title,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Container(
          height: 85,
          margin: const EdgeInsets.symmetric(horizontal: 4),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                color: color,
                size: 28,
              ),
              const SizedBox(height: 6),
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildInfoCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            "Aktivitas Sistem",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            "📚 Total buku tersedia : $totalBuku",
            style: const TextStyle(fontSize: 14),
          ),
          const SizedBox(height: 8),
          Text(
            "🏷️ Kategori aktif : $totalKategori",
            style: const TextStyle(fontSize: 14),
          ),
          const SizedBox(height: 8),
          Text(
            "🛒 Total transaksi : $totalTransaksi",
            style: const TextStyle(fontSize: 14),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F7FA),
      drawer: const Sidebar(),
      appBar: AppBar(
        title: const Text(
          "Dashboard",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: RefreshIndicator(
        onRefresh: loadData,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Halo, Admin 👋",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                "Selamat datang kembali",
                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontSize: 13,
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                "Ringkasan",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  buildStatCard(
                    title: "Buku",
                    total: totalBuku.toString(),
                    color: Colors.blue,
                  ),
                  const SizedBox(width: 8),
                  buildStatCard(
                    title: "Kategori",
                    total: totalKategori.toString(),
                    color: Colors.orange,
                  ),
                  const SizedBox(width: 8),
                  buildStatCard(
                    title: "Transaksi",
                    total: totalTransaksi.toString(),
                    color: Colors.green,
                  ),
                ],
              ),
              const SizedBox(height: 20),
              const Text(
                "Menu Cepat",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  buildMenuCard(
                    title: "Buku",
                    icon: Icons.menu_book,
                    color: Colors.blue,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const BukuPage(),
                        ),
                      );
                    },
                  ),
                  buildMenuCard(
                    title: "Kategori",
                    icon: Icons.category,
                    color: Colors.orange,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const KategoriPage(),
                        ),
                      );
                    },
                  ),
                  buildMenuCard(
                    title: "Transaksi",
                    icon: Icons.shopping_cart,
                    color: Colors.green,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const TransaksiPage(),
                        ),
                      );
                    },
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Expanded(
                child: buildInfoCard(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
