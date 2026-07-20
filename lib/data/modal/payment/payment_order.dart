class PaymentOrder {
  final String orderId;
  final int amount;
  final String currency;
  final String keyId;

  PaymentOrder({
    required this.orderId,
    required this.amount,
    required this.currency,
    required this.keyId,
  });

  factory PaymentOrder.fromJson(Map<String, dynamic> json) {
    return PaymentOrder(
      orderId: json['order_id'] as String,
      amount: json['amount'] as int,
      currency: json['currency'] as String,
      keyId: json['key_id'] as String,
    );
  }
}
