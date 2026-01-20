class CaptchaModel {
  final String imageUrl;
  final String captchaId;

  CaptchaModel({
    required this.imageUrl,
    required this.captchaId,
  });

  factory CaptchaModel.fromJson(Map<String, dynamic> json) {
    return CaptchaModel(
      imageUrl: json['image_url'],
      captchaId: json['captcha_id'],
    );
  }
}
