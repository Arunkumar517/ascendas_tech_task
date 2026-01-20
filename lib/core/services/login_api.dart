import '../model/login_model.dart';
import 'api_service.dart';

// Define API endpoints
class ConstApi {
  static const String login = "https://yourapi.com/login";
}

class LoginApi {
  final ApiService apiService;

  LoginApi(this.apiService);

  Future<LoginModel> login(String email, String password) async {
    final response = await apiService.post(
      ConstApi.login, // endpoint
      body: {
        "email": email,
        "password": password,
      },
    ); // should return Map<String, dynamic>

    return LoginModel.fromJson(response);
  }
}
