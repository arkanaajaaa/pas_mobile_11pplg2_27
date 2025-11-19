import 'dart:async';
import 'dart:io';
import 'package:pas_mobile_11pplg2_27/models/loginModel.dart';
import 'package:pas_mobile_11pplg2_27/network/clientNetwork.dart';
import 'package:http/http.dart' as http;

class ApiService {
  static Future<LoginModel> login(String username, String password) async {
    try {
      final url = Uri.parse("${ClientNetwork.baseUrl}/login");

      print("Calling API: $url");
      print("Username: $username");

      final response = await http.post(
        url,
        body: {
          "username": username,
          "password": password,
        },
      ).timeout(
        const Duration(seconds: 10),
        onTimeout: () {
          throw TimeoutException('Connection timeout');
        },
      );

      print("Response status: ${response.statusCode}");
      print("Response body: ${response.body}");

      if (response.statusCode == 200) {
        return loginModelFromJson(response.body);
      } else if (response.statusCode == 401) {
        // Unauthorized - password salah
        return LoginModel(
          status: false,
          message: "Username atau password salah",
        );
      } else if (response.statusCode == 404) {
        // Not found - user tidak ditemukan
        return LoginModel(
          status: false,
          message: "Username tidak ditemukan",
        );
      } else {
        throw Exception("Server error: ${response.statusCode}");
      }
    } on SocketException {
      throw Exception("Tidak ada koneksi internet");
    } on TimeoutException {
      throw Exception("Koneksi timeout. Coba lagi.");
    } on FormatException {
      throw Exception("Format response tidak valid");
    } catch (e) {
      print("API Error: $e");
      throw Exception("Gagal login: $e");
    }
  }
}