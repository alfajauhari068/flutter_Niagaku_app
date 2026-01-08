import 'package:flutter/material.dart';
import 'package:management_umkm_app/services/api_service.dart';

class TransactionPage extends StatefulWidget {
  const TransactionPage({super.key});

  @override
  State<TransactionPage> createState() => _TransactionPageState();
}

class _TransactionPageState extends State<TransactionPage> {
  List<Map<String, dynamic>> cart = [];
  List<Map<String, dynamic>> barangList = [];
  int? selectedBarangId;
  TextEditingController jumlahController = TextEditingController();
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadBarang();
  }

  Future<void> loadBarang() async {
    try {
      final result = await ApiService().getBarang();

      if (!mounted) return;

      if (result['success'] == true && result['data'] != null) {
        setState(() {
          final data = result['data'];
          if (data is List) {
            barangList = List<Map<String, dynamic>>.from(data);
          }
          isLoading = false;
        });
      } else {
        setState(() => isLoading = false);
      }
    } catch (e) {
      if (mounted) {
        setState(() => isLoading = false);
      }
    }
  }

  void tambahKeCart() {
    if (selectedBarangId == null || jumlahController.text.isEmpty) return;

    setState(() {
      cart.add({
        'id_barang': selectedBarangId!,
        'jumlah': int.parse(jumlahController.text),
      });
      jumlahController.clear();
    });
  }

  void simpanTransaksi() async {
    try {
      final result = await ApiService().tambahTransaksi(cart);

      if (mounted) {
        final bool success = result['success'] ?? false;
        final message = result['message'] ?? 'Terjadi kesalahan';

        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(message)));

        if (success) {
          setState(() => cart.clear());
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Error: $e')));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return Scaffold(
        appBar: AppBar(title: Text("Tambah Transaksi")),
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text("Tambah Transaksi")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            DropdownButtonFormField<int?>(
              hint: Text("Pilih Barang"),
              value: selectedBarangId,
              items: barangList
                  .map((b) {
                    final id = b['id_barang'];
                    if (id == null) return null;
                    final intId = id is int ? id : int.tryParse(id.toString());
                    if (intId == null) return null;
                    return DropdownMenuItem<int?>(
                      value: intId,
                      child: Text("${b['nama_barang']} (Stok: ${b['stok']})"),
                    );
                  })
                  .whereType<DropdownMenuItem<int?>>()
                  .toList(),
              onChanged: (val) => setState(() => selectedBarangId = val),
            ),
            TextField(
              controller: jumlahController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: "Jumlah"),
            ),
            ElevatedButton(
              onPressed: tambahKeCart,
              child: Text("Tambah Barang"),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: cart.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    title: Text("Barang ID: ${cart[index]['id_barang']}"),
                    subtitle: Text("Jumlah: ${cart[index]['jumlah']}"),
                    trailing: IconButton(
                      icon: Icon(Icons.delete),
                      onPressed: () => setState(() => cart.removeAt(index)),
                    ),
                  );
                },
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
              onPressed: cart.isEmpty ? null : simpanTransaksi,
              child: Text("Simpan Transaksi"),
            ),
            SizedBox(height: 50),
          ],
        ),
      ),
    );
  }
}
