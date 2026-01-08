import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class ApiService {
  static const String _baseUrl = "https://github.com/alfajauhari068.github.io/flutterBackend_Niagaku_app";

  // =========================== Simpan data user ke SharedPreferences
  Future<void> saveUser(int id, String username, String role) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('id', id);
    await prefs.setString('username', username);
    await prefs.setString('role', role);
  }

  // ============================ Register user ke backend
  static Future<Map<String, dynamic>> register(
    Map<String, dynamic> data,
  ) async {
    try {
      final response = await http
          .post(
            Uri.parse("$_baseUrl https://github.com/alfajauhari068.github.io/flutterBackend_Niagaku_app/auth/register.php"),
            headers: {"Content-Type": "application/json"},
            body: jsonEncode(data),
          )
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final result = jsonDecode(response.body) as Map<String, dynamic>;
        return {
          'success': result['success'] ?? false,
          'message': result['message'] ?? 'Registrasi gagal',
        };
      } else {
        return {
          'success': false,
          'message': 'Server error (Status: ${response.statusCode})',
        };
      }
    } catch (e) {
      return {'success': false, 'message': 'Error register: $e'};
    }
  }

  // =========================== Login user ke backend
  Future<Map<String, dynamic>> login(String username, String password) async {
    try {
      final response = await http
          .post(
            Uri.parse("$_baseUrl https://github.com/alfajauhari068.github.io/flutterBackend_Niagaku_app/auth/login.php"),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({'username': username, 'password': password}),
          )
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body) as Map<String, dynamic>;

        // Jika login berhasil, simpan data ke SharedPreferences
        final bool success = data['success'] ?? false;
        if (success && data['data'] != null) {
          final userData = data['data'] as Map<String, dynamic>;
          await saveUser(
            userData['id'] as int,
            userData['username'] as String? ?? '',
            userData['role'] as String? ?? '',
          );
        }

        return data;
      } else {
        return {
          'success': false,
          'message': 'Login gagal (Status: ${response.statusCode})',
        };
      }
    } catch (e) {
      return {'success': false, 'message': 'Error login: $e'};
    }
  }

  // =========================== Mengambil data profile user dari backend
  Future<Map<String, dynamic>> getProfile() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final id = prefs.getInt('id');

      // Cek apakah user_id ada di SharedPreferences
      if (id == null) {
        return {
          'success': false,
          'message': 'User ID tidak ditemukan. Silakan login kembali',
        };
      }

      print('DEBUG: Mengambil profil user dengan ID: $id');
      print('DEBUG: URL: $_baseUrl https://github.com/alfajauhari068.github.io/flutterBackend_Niagaku_app/auth/me.php');
      print('DEBUG: Body yang dikirim: {"id": $id}');

      final response = await http
          .post(
            Uri.parse('$_baseUrl/auth/me.php'),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({'id': id}),
          )
          .timeout(const Duration(seconds: 10));

      print('DEBUG: Status Code: ${response.statusCode}');
      print('DEBUG: Response Body: ${response.body}');

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body) as Map<String, dynamic>;

        print('DEBUG: Decoded Data: $data');

        // Pastikan response memiliki struktur yang diharapkan
        return {
          'success': data['status'] ?? false,
          'data': data['data'] ?? {},
          'message': data['message'] ?? '',
        };
      } else {
        return {
          'success': false,
          'message':
              'Gagal mengambil data profil (Status: ${response.statusCode})',
        };
      }
    } catch (e) {
      print('DEBUG: Error getProfile: $e');
      return {'success': false, 'message': 'Error getProfile: $e'};
    }
  }

  // =========================== Logout user (hapus data dari SharedPreferences)
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('id');
    await prefs.remove('nama');
    await prefs.remove('email');
    await prefs.remove('username');
    await prefs.remove('role');
  }

  // ============================ Mengambil data laba dari backend (untuk laporan detail)
  Future<Map<String, dynamic>> getLaba() async {
    final response = await http
        .get(Uri.parse("$_baseUrl https://github.com/alfajauhari068.github.io/flutterBackend_Niagaku_app/penjualan/index.php"))
        .timeout(const Duration(seconds: 10));

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Gagal mengambil data laba");
    }
  }

  // ============================ Mengambil data modal dari backend
  Future<Map<String, dynamic>> getModal() async {
    try {
      final response = await http.get(Uri.parse("$_baseUrl https://github.com/alfajauhari068.github.io/flutterBackend_Niagaku_app/modal/index.php"));

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body) as Map<String, dynamic>;

        final bool success = decoded['success'] ?? false;
        if (success) {
          return {'success': true, 'data': decoded['data'] ?? []};
        } else {
          return {
            'success': false,
            'message': decoded['message'] ?? 'Gagal mengambil data',
            'data': [],
          };
        }
      } else {
        return {'success': false, 'message': 'Server error', 'data': []};
      }
    } catch (e) {
      return {'success': false, 'message': 'Error getModal: $e', 'data': []};
    }
  }

  // ============================ Mengambil data stok barang

  Future<Map<String, dynamic>> getStokBarang() async {
    final response = await http.get(Uri.parse("$_baseUrl https://github.com/alfajauhari068.github.io/flutterBackend_Niagaku_app/barang/stok.php"));

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Gagal mengambil data stok barang");
    }
  }

  // =========================== Mengambil data barang dari backend
  Future<Map<String, dynamic>> getBarang() async {
    final response = await http.get(
      Uri.parse("$_baseUrl/barang/list_barang.php"),
    );

    if (response.statusCode == 200) {
      final decoded = jsonDecode(response.body);

      if (decoded is List) {
        return {'success': true, 'data': decoded};
      } else if (decoded is Map) {
        return decoded as Map<String, dynamic>;
      } else {
        return {'success': false, 'data': []};
      }
    } else {
      return {'success': false, 'data': []};
    }
  }

  // ============================ Menambah data transaksi penjualan ke backend

  Future<Map<String, dynamic>> tambahTransaksi(
    List<Map<String, dynamic>> items,
  ) async {
    try {
      final response = await http.post(
        Uri.parse("$_baseUrl https://github.com/alfajauhari068.github.io/flutterBackend_Niagaku_app/penjualan/tambah.php"),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'items': items}),
      );

      if (response.statusCode != 200) {
        return {'success': false, 'message': 'Server error'};
      }

      return jsonDecode(response.body);
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }

  Future<List<dynamic>> getTransaction() async {
    final response = await http.get(Uri.parse("$_baseUrl https://github.com/alfajauhari068.github.io/flutterBackend_Niagaku_app/penjualan/index.php"));

    final decoded = jsonDecode(response.body);

    if (decoded['success'] == true) {
      return decoded['data'];
    } else {
      throw Exception(decoded['message']);
    }
  }

  // ============================ Mengambil detail transaksi penjualan dari backend
  Future<List<dynamic>> getDetailTransaksi(int transaksiId) async {
    final response = await http.get(
      Uri.parse("$_baseUrl https://github.com/alfajauhari068.github.io/flutterBackend_Niagaku_app/penjualan/detail.php?transaksi_id=$transaksiId"),
    );

    final decoded = jsonDecode(response.body);

    if (decoded['success'] == true) {
      return decoded['data'];
    } else {
      throw Exception(decoded['message']);
    }
  }

  // ============================ Menambah barang baru ke backend
  Future<Map<String, dynamic>> tambahBarang(Map<String, dynamic> data) async {
    try {
      final response = await http
          .post(
            Uri.parse("$_baseUrl https://github.com/alfajauhari068.github.io/flutterBackend_Niagaku_app/barang/tambah.php"),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode(data),
          )
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final result = jsonDecode(response.body) as Map<String, dynamic>;
        return {
          'success': result['success'] ?? false,
          'message': result['message'] ?? 'Gagal menambah barang',
          'data': result['data'],
        };
      } else {
        return {
          'success': false,
          'message': 'Server error (Status: ${response.statusCode})',
        };
      }
    } catch (e) {
      return {'success': false, 'message': 'Error tambahBarang: $e'};
    }
  }

  // ============================ Edit barang ke backend
  Future<Map<String, dynamic>> editBarang(
    int barangId,
    Map<String, dynamic> data,
  ) async {
    try {
      final response = await http
          .post(
            Uri.parse("$_baseUrl https://github.com/alfajauhari068.github.io/flutterBackend_Niagaku_app/barang/edit.php"),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({...data, 'id': barangId}),
          )
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final result = jsonDecode(response.body) as Map<String, dynamic>;
        return {
          'success': result['success'] ?? false,
          'message': result['message'] ?? 'Gagal mengedit barang',
          'data': result['data'],
        };
      } else {
        return {
          'success': false,
          'message': 'Server error (Status: ${response.statusCode})',
        };
      }
    } catch (e) {
      return {'success': false, 'message': 'Error editBarang: $e'};
    }
  }

  // ============================ Hapus barang dari backend
  Future<Map<String, dynamic>> hapusBarang(int barangId) async {
    try {
      final response = await http
          .post(
            Uri.parse("$_baseUrl https://github.com/alfajauhari068.github.io/flutterBackend_Niagaku_app/barang/hapus.php"),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({'id': barangId}),
          )
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final result = jsonDecode(response.body) as Map<String, dynamic>;
        return {
          'success': result['success'] ?? false,
          'message': result['message'] ?? 'Gagal menghapus barang',
        };
      } else {
        return {
          'success': false,
          'message': 'Server error (Status: ${response.statusCode})',
        };
      }
    } catch (e) {
      return {'success': false, 'message': 'Error hapusBarang: $e'};
    }
  }
}
