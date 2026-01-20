import 'dart:convert';
import 'package:ascendas_tech_task/constant/const_api.dart';
import 'package:ascendas_tech_task/core/services/api_service.dart';
import 'package:http/http.dart' as http;
import '../model/captcha_model.dart';

class CaptchaApi {
  final ApiService apiService;

  CaptchaApi(this.apiService);

  Future<CaptchaModel> fetchCaptcha() async {
    final response = await http.get(Uri.parse("${ApiConst.baseurl}/captcha"));

    if (response.statusCode == 200) {
      return CaptchaModel.fromJson(jsonDecode(response.body));
    } else {
      throw Exception("Captcha fetch failed");
    }
  }
}
