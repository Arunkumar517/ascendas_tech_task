import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/repository/captcha_repo.dart';
import '../event/captcha_event.dart';
import '../state/captcha_state.dart';

class CaptchaBloc extends Bloc<CaptchaEvent, CaptchaState> {
  final CaptchaRepository repository;

  CaptchaBloc(this.repository) : super(CaptchaInitial()) {
    on<FetchCaptcha>((event, emit) async {
      emit(CaptchaLoading());
      try {
        final captcha = await repository.getCaptcha();
        emit(CaptchaLoaded(captcha));
      } catch (e) {
        emit(CaptchaFailure(e.toString()));
      }
    });
  }
}
