import 'package:flutter/material.dart';
import 'api_service.dart';

class FormProduk extends StatelessWidget {
  final nama = TextEditingController();
  final harga = TextEditingController();
  final stok = TextEditingController();

  FormProduk({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Tambah Produk")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: nama, decoration: InputDecoration(labelText: "Nama")),
            TextField(controller: harga, decoration: InputDecoration(labelText: "Harga")),
            TextField(controller: stok, decoration: InputDecoration(labelText: "Stok")),
            SizedBox(height: 20),
            ElevatedButton(
              child: Text("Simpan"),
              onPressed: () {
                ApiService.tambahProduk({
                  "nama_produk": nama.text,
                  "harga": harga.text,
                  "stok": stok.text,
                });
                Navigator.pop(context);
              },
            )
          ],
        ),
      ),
    );
  }
}