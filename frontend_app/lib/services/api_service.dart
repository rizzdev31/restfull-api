import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/mahasiswa.dart';

class ApiService {
  // PENTING: Sesuaikan dengan environment Anda
  // Windows/Mac Emulator Android: http://10.0.2.2:8080/api
  // iOS Simulator: http://localhost:8080/api
  // Device Fisik: http://192.168.X.X:8080/api (IP komputer Anda)
  static const String baseUrl = 'http://192.168.1.10:8080/api';
  
  // GET - Ambil semua mahasiswa
  Future<List<Mahasiswa>> getMahasiswa() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/mahasiswa'),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonData = json.decode(response.body);
        final List<dynamic> data = jsonData['data'];
        return data.map((json) => Mahasiswa.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load mahasiswa: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  // GET - Ambil satu mahasiswa berdasarkan ID
  Future<Mahasiswa> getMahasiswaById(int id) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/mahasiswa/$id'),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonData = json.decode(response.body);
        return Mahasiswa.fromJson(jsonData['data']);
      } else {
        throw Exception('Failed to load mahasiswa: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  // POST - Tambah mahasiswa baru
  Future<Mahasiswa> createMahasiswa(Mahasiswa mahasiswa) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/mahasiswa'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          'nim': mahasiswa.nim,
          'nama': mahasiswa.nama,
          'jurusan': mahasiswa.jurusan,
          'email': mahasiswa.email,
        }),
      );

      if (response.statusCode == 201) {
        final Map<String, dynamic> jsonData = json.decode(response.body);
        return Mahasiswa.fromJson(jsonData['data']);
      } else {
        final Map<String, dynamic> errorData = json.decode(response.body);
        throw Exception(errorData['message'] ?? 'Failed to create mahasiswa');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  // PUT - Update mahasiswa
  Future<Mahasiswa> updateMahasiswa(int id, Mahasiswa mahasiswa) async {
    try {
      final response = await http.put(
        Uri.parse('$baseUrl/mahasiswa/$id'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          'nim': mahasiswa.nim,
          'nama': mahasiswa.nama,
          'jurusan': mahasiswa.jurusan,
          'email': mahasiswa.email,
        }),
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonData = json.decode(response.body);
        return Mahasiswa.fromJson(jsonData['data']);
      } else {
        final Map<String, dynamic> errorData = json.decode(response.body);
        throw Exception(errorData['message'] ?? 'Failed to update mahasiswa');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  // DELETE - Hapus mahasiswa
  Future<void> deleteMahasiswa(int id) async {
    try {
      final response = await http.delete(
        Uri.parse('$baseUrl/mahasiswa/$id'),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode != 200) {
        final Map<String, dynamic> errorData = json.decode(response.body);
        throw Exception(errorData['message'] ?? 'Failed to delete mahasiswa');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }
}