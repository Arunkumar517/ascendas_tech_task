import '../../core/model/captcha_model.dart';

abstract class CaptchaState {}

class CaptchaInitial extends CaptchaState {}

class CaptchaLoading extends CaptchaState {}

class CaptchaLoaded extends CaptchaState {
  final CaptchaModel captcha;
  CaptchaLoaded(this.captcha);
}

class CaptchaFailure extends CaptchaState {
  final String error;
  CaptchaFailure(this.error);
}
