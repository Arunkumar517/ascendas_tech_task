import '../model/registeration_model.dart';
import '../services/registration_api.dart';

class RegistrationRepository {
  final RegistrationApi api;

  RegistrationRepository(this.api);

  Future<RegistrationModel> registerUser({
    required String businessName,
    required String name,
    required String email,
    required String phone,
    required String password,
    required String captcha,
  }) async {
    final response = await api.register(
      businessName: businessName,
      name: name,
      email: email,
      phone: phone,
      password: password,
      captcha: captcha,
    );
    return RegistrationModel.fromJson(response);
  }
}
