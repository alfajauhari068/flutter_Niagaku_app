import 'package:flutter/material.dart';
import 'package:management_umkm_app/services/api_service.dart';

class LabaPage extends StatefulWidget {
  const LabaPage({super.key});

  @override
  State<LabaPage> createState() => _LabaPageState();
}

class _LabaPageState extends State<LabaPage> {
  late Future<List<dynamic>> futurePenjualan;

  @override
  void initState() {
    super.initState();
    futurePenjualan = ApiService().getTransaction();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 234, 242, 245),
      appBar: AppBar(
        elevation: 0,
        toolbarHeight: 78,
        centerTitle: true,

        leadingWidth: 95,
        leading: Row(
          children: [
            IconButton(
              icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Stack(
                  alignment: Alignment.center,
                  children: const [
                    Icon(
                      Icons.account_balance_wallet,
                      color: Colors.white,
                      size: 30,
                    ),
                    Positioned(
                      right: -5,
                      top: 5,
                      child: Icon(
                        Icons.trending_up,
                        color: Colors.lightGreenAccent,
                        size: 30,
                        weight: 900,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                const Text(
                  "NiagaKu",
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w900,
                    color: Colors.white70,
                    letterSpacing: 0.9,
                  ),
                ),
              ],
            ),
          ],
        ),

        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.white),
            onPressed: () {
            },
          ),
          IconButton(
            icon: const Icon(Icons.notifications_none, color: Colors.white),
            onPressed: () {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(const SnackBar(content: Text('Notifikasi')));
            },
          ),
          const SizedBox(width: 8),
        ],

        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color.fromARGB(255, 132, 189, 239),
                Color.fromARGB(172, 2, 65, 160),
              ],
            ),
          ),
        ),
      ),

      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: const AssetImage("assets/images/bg-laba2.jpg"),
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(
              Colors.white.withOpacity(0.9),
              BlendMode.dstATop,
            ),
          ),
        ),
        child: FutureBuilder<List<dynamic>>(
          future: futurePenjualan,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            if (snapshot.hasError) {
              return Center(child: Text(snapshot.error.toString()));
            }

            final data = snapshot.data!;
            if (data.isEmpty) {
              return const Center(child: Text("Data penjualan belum tersedia"));
            }

            double totalPenjualan = 0;
            double totalLaba = 0;
            int totalTransaksi = data.length;

            for (var item in data) {
              totalPenjualan += double.parse(item['total'].toString());
              totalLaba += double.parse(item['laba'].toString());
            }

            double persentaseLaba = (totalLaba / totalPenjualan) * 100;

            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _summaryCard(totalLaba, persentaseLaba),
                  const SizedBox(height: 20),
                  _infoGrid(
                    totalPenjualan: totalPenjualan,
                    totalTransaksi: totalTransaksi,
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    "Detail Laba Transaksi",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  ...data.map((item) => _transactionCard(item)).toList(),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _summaryCard(double laba, double persen) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [Colors.green, Colors.teal]),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Total Laba", style: TextStyle(color: Colors.white70)),
          const SizedBox(height: 8),
          Text(
            "Rp ${laba.toStringAsFixed(0)}",
            style: const TextStyle(
              fontSize: 24,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            "Persentase Laba: ${persen.toStringAsFixed(1)}%",
            style: const TextStyle(color: Colors.white),
          ),
        ],
      ),
    );
  }

  Widget _infoGrid({
    required double totalPenjualan,
    required int totalTransaksi,
  }) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      children: [
        _infoCard(
          icon: Icons.receipt,
          title: "Total Penjualan",
          value: "Rp ${totalPenjualan.toStringAsFixed(0)}",
          color: Colors.blue,
        ),
        _infoCard(
          icon: Icons.shopping_cart,
          title: "Total Transaksi",
          value: "$totalTransaksi",
          color: Colors.orange,
        ),
      ],
    );
  }

  Widget _infoCard({
    required IconData icon,
    required String title,
    required String value,
    required Color color,
  }) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 32),
            const SizedBox(height: 8),
            Text(title, style: const TextStyle(fontSize: 12)),
            const SizedBox(height: 4),
            Text(
              value,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }

  Widget _transactionCard(Map<String, dynamic> item) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: const Icon(Icons.trending_up, color: Colors.green),
        title: Text("Tanggal: ${item['tanggal']}"),
        subtitle: Text("Total: Rp ${item['total']}"),
        trailing: Text(
          "+Rp ${item['laba']}",
          style: const TextStyle(
            color: Colors.green,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
