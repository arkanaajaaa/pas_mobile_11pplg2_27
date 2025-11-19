import 'package:pas_mobile_11pplg2_27/models/loginModel.dart';
import 'package:pas_mobile_11pplg2_27/network/clientNetwork.dart';
import 'package:http/http.dart' as http;

class ApiService {
  static Future<LoginModel> login(String username, String password) async {
    final url = Uri.parse("${ClientNetwork.baseUrl}/login");

    final response = await http.post(
      url,
      body: {
        "username": username,
        "password": password,
      },
    );

    if (response.statusCode == 200) {
      return loginModelFromJson(response.body);
    } else {
      throw Exception("Failed to login: ${response.reasonPhrase}");
    }
  }
}
