import 'package:flutter/material.dart';
import '../models/mahasiswa.dart';
import '../services/api_service.dart';

class MahasiswaProvider extends ChangeNotifier {
  final ApiService _apiService = ApiService();
  
  List<Mahasiswa> _mahasiswaList = [];
  bool _isLoading = false;
  String _errorMessage = '';

  List<Mahasiswa> get mahasiswaList => _mahasiswaList;
  bool get isLoading => _isLoading;
  String get errorMessage => _errorMessage;

  // Fetch all mahasiswa
  Future<void> fetchMahasiswa() async {
    _isLoading = true;
    _errorMessage = '';
    notifyListeners();

    try {
      _mahasiswaList = await _apiService.getMahasiswa();
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _isLoading = false;
      _errorMessage = e.toString();
      notifyListeners();
    }
  }

  // Add new mahasiswa
  Future<bool> addMahasiswa(Mahasiswa mahasiswa) async {
    _isLoading = true;
    _errorMessage = '';
    notifyListeners();

    try {
      final newMahasiswa = await _apiService.createMahasiswa(mahasiswa);
      _mahasiswaList.add(newMahasiswa);
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _isLoading = false;
      _errorMessage = e.toString();
      notifyListeners();
      return false;
    }
  }

  // Update mahasiswa
  Future<bool> updateMahasiswa(int id, Mahasiswa mahasiswa) async {
    _isLoading = true;
    _errorMessage = '';
    notifyListeners();

    try {
      final updatedMahasiswa = await _apiService.updateMahasiswa(id, mahasiswa);
      final index = _mahasiswaList.indexWhere((m) => m.id == id);
      if (index != -1) {
        _mahasiswaList[index] = updatedMahasiswa;
      }
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _isLoading = false;
      _errorMessage = e.toString();
      notifyListeners();
      return false;
    }
  }

  // Delete mahasiswa
  Future<bool> deleteMahasiswa(int id) async {
    _isLoading = true;
    _errorMessage = '';
    notifyListeners();

    try {
      await _apiService.deleteMahasiswa(id);
      _mahasiswaList.removeWhere((m) => m.id == id);
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _isLoading = false;
      _errorMessage = e.toString();
      notifyListeners();
      return false;
    }
  }

  // Clear error message
  void clearError() {
    _errorMessage = '';
    notifyListeners();
  }
}