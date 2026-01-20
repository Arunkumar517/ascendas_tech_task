class ForgotModel {
  final bool success;
  final String message;

  ForgotModel({required this.success, required this.message});

  factory ForgotModel.fromJson(Map<String, dynamic> json) {
    return ForgotModel(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
    );
  }
}
