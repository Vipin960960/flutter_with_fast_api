import 'package:flutter/foundation.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';

import '../../../core/payment/razorpay_service.dart';
import '../../../domain/usecase/payment_usecase.dart';

class RazorpayPaymentScreenController {
  final PaymentUseCase useCase;
  final RazorpayService razorpayService = RazorpayService();

  // ValueNotifiers -> sirf inko listen karne wale widgets rebuild honge,
  // poori screen nahi (ValueListenableBuilder ke saath UI mein use karo)
  final ValueNotifier<bool> isProcessing = ValueNotifier(false);
  final ValueNotifier<String?> statusMessage = ValueNotifier(null);
  final ValueNotifier<bool?> isVerified = ValueNotifier(null);

  RazorpayPaymentScreenController({required this.useCase}) {
    razorpayService.init(
      onSuccess: _onPaymentSuccess,
      onError: _onPaymentError,
      onExternalWallet: (_) {},
    );
  }

  String? _pendingOrderId;

  Future<void> startPayment({
    required double amount,
    required String appName,
    required String description,
  }) async {
    isProcessing.value = true;
    statusMessage.value = "Creating order...";
    isVerified.value = null;

    final orderResponse = await useCase.createOrder(amount);

    if (!orderResponse.isSuccess) {
      isProcessing.value = false;
      statusMessage.value = orderResponse.error ?? "Failed to create order";
      return;
    }

    final order = orderResponse.data!;
    _pendingOrderId = order.orderId;
    statusMessage.value = "Opening checkout...";

    razorpayService.openCheckout(
      keyId: order.keyId,
      orderId: order.orderId,
      amountInPaise: order.amount,
      name: appName,
      description: description,
    );
  }

  Future<void> _onPaymentSuccess(PaymentSuccessResponse response) async {
    statusMessage.value = "Verifying payment...";

    final result = await useCase.verifyPayment(
      orderId: response.orderId ?? _pendingOrderId ?? '',
      paymentId: response.paymentId ?? '',
      signature: response.signature ?? '',
    );

    isProcessing.value = false;

    if (result.isSuccess && result.data!.verified) {
      isVerified.value = true;
      statusMessage.value = "Payment successful";
    } else {
      isVerified.value = false;
      statusMessage.value = result.data?.message ?? "Verification failed";
    }
  }

  void _onPaymentError(PaymentFailureResponse response) {
    isProcessing.value = false;
    isVerified.value = false;
    statusMessage.value = response.message ?? "Payment failed";
  }

  void dispose() {
    razorpayService.dispose();
    isProcessing.dispose();
    statusMessage.dispose();
    isVerified.dispose();
  }
}
