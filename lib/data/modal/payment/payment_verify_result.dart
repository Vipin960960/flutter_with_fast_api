class PaymentVerifyResult {
  final bool verified;
  final String message;

  PaymentVerifyResult({required this.verified, required this.message});

  factory PaymentVerifyResult.fromJson(Map<String, dynamic> json) {
    return PaymentVerifyResult(
      verified: json['verified'] as bool,
      message: json['message'] as String? ?? '',
    );
  }
}
