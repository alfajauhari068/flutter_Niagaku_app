import 'package:flutter/material.dart';
import 'package:management_umkm_app/pages/detail_transaksi_page.dart';
import 'package:management_umkm_app/services/api_service.dart';

class PenjualanPage extends StatefulWidget {
  const PenjualanPage({super.key});

  @override
  State<PenjualanPage> createState() => _PenjualanPageState();
}

class _PenjualanPageState extends State<PenjualanPage> {
  late Future<List<dynamic>> futurePenjualan;

  double hitungTotalPenjualan(List data) {
    return data.fold(0.0, (sum, item) {
      final total = item['total'];
      final value = total is num
          ? total.toDouble()
          : double.tryParse(total.toString()) ?? 0.0;
      return sum + value;
    });
  }

  int hitungTotalBarang(List data) {
    return data.fold(0, (sum, item) {
      final jumlah = item['jumlah'];
      final value = jumlah is int
          ? jumlah
          : int.tryParse(jumlah.toString()) ?? 0;
      return sum + value;
    });
  }

  double hitungTotalLaba(List data) {
    return data.fold(0.0, (sum, item) {
      final laba = item['laba'];
      final value = laba is num
          ? laba.toDouble()
          : double.tryParse(laba.toString()) ?? 0.0;
      return sum + value;
    });
  }

  @override
  void initState() {
    super.initState();
    futurePenjualan = ApiService().getTransaction();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 237, 247, 252),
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
                      size: 26,
                    ),
                    Positioned(
                      right: -2,
                      top: -2,
                      child: Icon(
                        Icons.trending_up,
                        color: Colors.lightGreenAccent,
                        size: 14,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                const Text(
                  "NiagaKu",
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: Colors.white70,
                    letterSpacing: 0.4,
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
            image: const AssetImage("assets/images/bg-penjualan.jpg"),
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
              return const Center(child: Text("Belum ada penjualan"));
            }

            final totalPenjualan = hitungTotalPenjualan(data);
            final totalBarang = hitungTotalBarang(data);
            final totalLaba = hitungTotalLaba(data);

            return Column(
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  margin: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.green.shade50,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Ringkasan Penjualan",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text("Jumlah Transaksi : ${data.length}"),
                      Text("Total Barang Terjual : $totalBarang"),
                      Text(
                        "Total Penjualan : Rp ${totalPenjualan.toStringAsFixed(0)}",
                      ),
                      Text(
                        "Total Laba : Rp ${totalLaba.toStringAsFixed(0)}",
                        style: const TextStyle(color: Colors.green),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    itemCount: data.length,
                    itemBuilder: (context, index) {
                      final item = data[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        child: ListTile(
                          leading: const Icon(Icons.shopping_cart),
                          title: Text("Penjualan #${item['id']}"),
                          subtitle: Text("Tanggal: ${item['tanggal']}"),
                          trailing: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text("Rp ${item['total']}"),
                              Text(
                                "Laba: ${item['laba']}",
                                style: const TextStyle(
                                  color: Colors.green,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => DetailTransaksiPage(
                                  transaksiId: int.parse(item['id'].toString()),
                                ),
                              ),
                            );
                          },
                        ),
                      );
                    },
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class PenjualanCard extends StatelessWidget {
  final String barangId;
  final String tanggal;
  final String jumlah;
  final String total;
  final String laba;

  const PenjualanCard({
    super.key,
    required this.barangId,
    required this.tanggal,
    required this.jumlah,
    required this.total,
    required this.laba,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Barang ID: $barangId',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 8),
            Text('Tanggal: $tanggal'),
            Text('Jumlah: $jumlah'),
            Text('Total: Rp. $total'),
            Text(
              'Laba: Rp. $laba',
              style: const TextStyle(
                color: Colors.green,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
