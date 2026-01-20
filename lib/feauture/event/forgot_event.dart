import 'package:equatable/equatable.dart';

abstract class ForgotEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

// Event to send OTP
class SendOtpPressed extends ForgotEvent {
  final String email;
  SendOtpPressed(this.email);

  @override
  List<Object?> get props => [email];
}

// Event to reset password
class ResetPasswordPressed extends ForgotEvent {
  final String email;
  final String password;

  ResetPasswordPressed({
    required this.email,
    required this.password,
  });

  @override
  List<Object?> get props => [email, password];
}
