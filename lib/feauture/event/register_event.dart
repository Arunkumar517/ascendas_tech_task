import 'package:equatable/equatable.dart';

abstract class RegistrationEvent extends Equatable {
  @override
  List<Object> get props => [];
}

class RegistrationButtonPressed extends RegistrationEvent {
  final String businessName;
  final String name;
  final String email;
  final String phone;
  final String password;
  final String captcha;

  RegistrationButtonPressed({
    required this.businessName,
    required this.name,
    required this.email,
    required this.phone,
    required this.password,
    required this.captcha,
  });

  @override
  List<Object> get props => [businessName, name, email, phone, password, captcha];
}
