import 'dart:async';
import 'dart:io';
import 'package:pas_mobile_11pplg2_27/models/registerModel.dart';
import 'package:http/http.dart' as http;

class ApiService {
  static Future<Registermodel> register(
      String fullName, String username, String email, String password) async {
    
    try {
      final uri = Uri.parse('https://mediadwi.com/api/latihan/register-user');

      print("Calling register API: $uri");
      print("Data: fullName=$fullName, username=$username, email=$email");

      final response = await http.post(
        uri,
        body: {
          "full_name": fullName,
          "username": username,  
          "email": email,
          "password": password,
        },
      ).timeout(
        const Duration(seconds: 10),
        onTimeout: () {
          throw TimeoutException('Connection timeout');
        },
      );

      print("Register response status: ${response.statusCode}");
      print("Register response body: ${response.body}");

      if (response.statusCode == 200 || response.statusCode == 400) {
        return registermodelFromJson(response.body);
      } else if (response.statusCode == 409) {
        // Conflict - user sudah ada
        return Registermodel(
          status: false,
          message: "Username atau email sudah digunakan",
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
      print("Register API Error: $e");
      throw Exception("Gagal register: $e");
    }
  }
}