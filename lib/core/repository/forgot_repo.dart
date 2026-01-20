import '../model/forgot_model.dart';
import '../services/forgot_api.dart';

class ForgotRepository {
  final ForgotApi api;

  ForgotRepository(this.api);

  Future<ForgotModel> sendOtp(String email) async {
    final response = await api.sendOtp(email);
    return ForgotModel.fromJson(response);
  }

  Future<ForgotModel> resetPassword(
      String email, String password) async {
    final response = await api.resetPassword(email, password);
    return ForgotModel.fromJson(response);
  }
}
