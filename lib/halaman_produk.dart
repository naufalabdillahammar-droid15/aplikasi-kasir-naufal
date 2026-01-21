import 'package:flutter/material.dart';
import 'api_service.dart';
import 'form_produk.dart';

class HalamanProduk extends StatefulWidget {
  const HalamanProduk({super.key});

  @override
  State<HalamanProduk> createState() => _HalamanProdukState();
}

class _HalamanProdukState extends State<HalamanProduk> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Aplikasi Kasir")),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => FormProduk()),
          ).then((_) => setState(() {})); // refresh setelah tambah
        },
      ),
      body: FutureBuilder<List>(
        future: ApiService.getProduk(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(child: Text("Data kosong"));
          }

          final data = snapshot.data!;

          return ListView.builder(
            itemCount: data.length,
            itemBuilder: (context, i) {
              return ListTile(
                title: Text(data[i]['nama_produk']),
                subtitle: Text("Rp ${data[i]['harga']}"),
                trailing: IconButton(
                  icon: Icon(Icons.delete),
                  onPressed: () async {
                    await ApiService.hapusProduk(data[i]['id']);
                    setState(() {});
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
