import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/repository/forgot_repo.dart';
import '../event/forgot_event.dart';
import '../state/forgot_state.dart';

class ForgotBloc extends Bloc<ForgotEvent, ForgotState> {
  final ForgotRepository repository;

  ForgotBloc(this.repository) : super(ForgotInitial()) {
    // Send OTP
    on<SendOtpPressed>((event, emit) async {
      emit(ForgotLoading());
      try {
        final result = await repository.sendOtp(event.email);
        if (result.success) {
          emit(ForgotOtpSent(result.message));
        } else {
          emit(ForgotFailure(result.message));
        }
      } catch (e) {
        emit(ForgotFailure(e.toString()));
      }
    });

    // Reset Password
    on<ResetPasswordPressed>((event, emit) async {
      emit(ForgotLoading());
      try {
        final result = await repository.resetPassword(event.email, event.password);
        if (result.success) {
          emit(ForgotPasswordReset(result.message));
        } else {
          emit(ForgotFailure(result.message));
        }
      } catch (e) {
        emit(ForgotFailure(e.toString()));
      }
    });
  }
}
