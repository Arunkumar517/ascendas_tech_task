import '../../../core/services/api_service.dart';

class RegistrationApi {
  final ApiService apiService;

  RegistrationApi(this.apiService);

  Future<Map<String, dynamic>> register({
    required String businessName,
    required String name,
    required String email,
    required String phone,
    required String password,
    required String captcha,
  }) async {
    return await apiService.post(
      "register",
      body: {
        "bussiness_name": businessName,
        "persion_name": name,
        "email": email,
        "phone_number": phone,
        "password": password,
        "captcha": captcha,
      },
    );
  }
}
