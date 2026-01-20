import 'package:equatable/equatable.dart';

abstract class ForgotState extends Equatable {
  @override
  List<Object?> get props => [];
}

class ForgotInitial extends ForgotState {}

class ForgotLoading extends ForgotState {}

class ForgotOtpSent extends ForgotState {
  final String message;
  ForgotOtpSent(this.message);

  @override
  List<Object?> get props => [message];
}

class ForgotPasswordReset extends ForgotState {
  final String message;
  ForgotPasswordReset(this.message);

  @override
  List<Object?> get props => [message];
}

class ForgotFailure extends ForgotState {
  final String error;
  ForgotFailure(this.error);

  @override
  List<Object?> get props => [error];
}
