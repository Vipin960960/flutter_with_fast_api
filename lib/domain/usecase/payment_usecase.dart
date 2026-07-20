import '../../data/modal/payment/payment_order.dart';
import '../../data/modal/payment/payment_verify_result.dart';
import '../../presentation/utility/api_reponse.dart';
import '../repository/payment_repository.dart';

class PaymentUseCase {
  PaymentRepository repository;

  PaymentUseCase({required this.repository});

  Future<ApiResponse<PaymentOrder>> createOrder(double amount) {
    return repository.createOrder(amount);
  }

  Future<ApiResponse<PaymentVerifyResult>> verifyPayment({
    required String orderId,
    required String paymentId,
    required String signature,
  }) {
    return repository.verifyPayment(
      orderId: orderId,
      paymentId: paymentId,
      signature: signature,
    );
  }
}
