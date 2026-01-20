class RegistrationModel {
  final bool success;
  final String message;

  RegistrationModel({
    required this.success,
    required this.message,
  });

  factory RegistrationModel.fromJson(Map<String, dynamic> json) {
    return RegistrationModel(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
    );
  }
}
