import 'dart:convert';
import 'package:ascendas_tech_task/constant/const_api.dart';
import 'package:http/http.dart' as http;

class ApiService {
  /// GET request
  Future<dynamic> get(String endpoint) async {
    final url = Uri.parse(ApiConst.baseurl + endpoint);

    final response = await http.get(
      url,
      headers: {"Content-Type": "application/json"},
    );

    return _handleResponse(response);
  }

  /// POST request
  Future<dynamic> post(String endpoint, {Map<String, dynamic>? body}) async {
    final url = Uri.parse(ApiConst.baseurl + endpoint);
    print("url: $url");
    final response = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(body),
    );
    print("response: $response");
    return _handleResponse(response);
  }

  /// Common response handler
  dynamic _handleResponse(http.Response response) {
    if (response.statusCode == 200 || response.statusCode == 201) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Error ${response.statusCode}: ${response.body}");
    }
  }
}
