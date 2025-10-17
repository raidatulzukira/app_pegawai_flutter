import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl =
      "http://192.168.43.228:8085"; // ganti IP sesuai laptop kamu

  // LOGIN
  static Future<Map<String, dynamic>> login(
    String username,
    String password,
  ) async {
    final response = await http.post(
      Uri.parse("$baseUrl/login.php"),
      body: {"username": username, "password": password},
    );
    return json.decode(response.body);
  }

  // REGISTER
  static Future<Map<String, dynamic>> register(
    String username,
    String email,
    String password,
  ) async {
    final response = await http.post(
      Uri.parse("$baseUrl/register.php"),
      body: {"username": username, "email": email, "password": password},
    );
    return json.decode(response.body);
  }

  // GET PEGAWAI
  static Future<List<dynamic>> getPegawai() async {
    final response = await http.get(Uri.parse("$baseUrl/getPegawai.php"));
    final data = json.decode(response.body);
    return data['data'] ?? [];
  }

  // ADD PEGAWAI
  static Future<Map<String, dynamic>> addPegawai(
    String nama,
    String jabatan,
    String gaji,
  ) async {
    final response = await http.post(
      Uri.parse("$baseUrl/addPegawai.php"),
      body: {"nama": nama, "jabatan": jabatan, "gaji": gaji},
    );
    return json.decode(response.body);
  }

  // EDIT PEGAWAI
  static Future<Map<String, dynamic>> editPegawai(
    String id,
    String nama,
    String jabatan,
    String gaji,
  ) async {
    final response = await http.post(
      Uri.parse("$baseUrl/editPegawai.php"),
      body: {"id": id, "nama": nama, "jabatan": jabatan, "gaji": gaji},
    );
    return json.decode(response.body);
  }

  // DELETE PEGAWAI
  static Future<Map<String, dynamic>> deletePegawai(String id) async {
    final response = await http.post(
      Uri.parse("$baseUrl/deletePegawai.php"),
      body: {"id": id},
    );
    return json.decode(response.body);
  }
}
