import '../../../core/services/api_service.dart';

class ForgotApi {
  final ApiService apiService;

  ForgotApi(this.apiService);

  Future<Map<String, dynamic>> sendOtp(String email) async {
    return await apiService.post(
      "forgot-password/send-otp",
      body: {"email": email},
    );
  }

  Future<Map<String, dynamic>> resetPassword(
      String email,
      String password,
      ) async {
    return await apiService.post(
      "forgot-password/reset",
      body: {
        "email": email,
        "new_password": password,

      },
    );
  }
}
