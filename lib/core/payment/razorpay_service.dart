import 'package:razorpay_flutter/razorpay_flutter.dart';

class RazorpayService {
  final Razorpay _razorpay = Razorpay();

  void init({
    required void Function(PaymentSuccessResponse) onSuccess,
    required void Function(PaymentFailureResponse) onError,
    required void Function(ExternalWalletResponse) onExternalWallet,
  }) {
    _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, onSuccess);
    _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, onError);
    _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, onExternalWallet);
  }

  void openCheckout({
    required String keyId,
    required String orderId,
    required int amountInPaise,
    required String name,
    required String description,
    String? contactPhone,
    String? contactEmail,
  }) {
    _razorpay.open({
      'key': keyId,
      'order_id': orderId,
      'amount': amountInPaise,
      'name': name,
      'description': description,
      'prefill': {
        'contact': contactPhone ?? '',
        'email': contactEmail ?? '',
      },
      'theme': {'color': '#3399CC'},
    });
  }

  void dispose() => _razorpay.clear();
}
