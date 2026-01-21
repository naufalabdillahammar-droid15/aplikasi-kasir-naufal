import 'package:http/http.dart' as http;
import 'dart:convert';

class ApiService {
  static const String baseUrl = "http://localhost/kasir_naufal/api";

  static Future<List> getProduk() async {
    final res = await http.get(Uri.parse("${baseUrl}getProduk.php"));
    return json.decode(res.body);
  }

  static Future<void> tambahProduk(Map<String, dynamic> data) async {
    try {
      final response = await http.post(
        Uri.parse("$baseUrl/produk/create.php"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(data),
      );

      if (response.statusCode != 200) {
        throw Exception('Failed to add product: ${response.body}');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  static Future editProduk(Map data) async {
    await http.post(Uri.parse("${baseUrl}editProduk.php"), body: data);
  }

  static Future hapusProduk(String id) async {
    await http.post(Uri.parse("${baseUrl}hapusProduk.php"), body: {"id": id});
  }
}
