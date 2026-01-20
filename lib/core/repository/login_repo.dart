import '../model/login_model.dart';
import '../services/login_api.dart';

class LoginRepository {
  final LoginApi loginApi;

  LoginRepository(this.loginApi);

  Future<LoginModel> login(String email, String password) async {
    final response = await loginApi.login(email, password); // response is Map<String, dynamic>
    return LoginModel.fromJson(response as Map<String, dynamic>); // convert Map to LoginModel
  }
}
