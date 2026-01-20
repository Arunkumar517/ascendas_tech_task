import '../model/captcha_model.dart';
import '../services/captcha_api.dart';

class CaptchaRepository {
  final CaptchaApi api;

  CaptchaRepository(this.api);

  Future<CaptchaModel> getCaptcha() {
    return api.fetchCaptcha();
  }
}
