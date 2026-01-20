import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/repository/register_repo.dart';
import '../event/register_event.dart';
import '../state/register_state.dart';

class RegistrationBloc extends Bloc<RegistrationEvent, RegistrationState> {
  final RegistrationRepository repository;

  RegistrationBloc(this.repository, captchaApi) : super(RegistrationInitial()) {
    on<RegistrationButtonPressed>((event, emit) async {
      emit(RegistrationLoading());
      try {
        final result = await repository.registerUser(
          businessName: event.businessName,
          name: event.name,
          email: event.email,
          phone: event.phone,
          password: event.password,
          captcha: event.captcha,
        );
        if (result.success) {
          emit(RegistrationSuccess(result.message));
        } else {
          emit(RegistrationFailure(result.message));
        }
      } catch (e) {
        emit(RegistrationFailure(e.toString()));
      }
    });
  }
}
