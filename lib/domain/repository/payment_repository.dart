import '../../data/modal/payment/payment_order.dart';
import '../../data/modal/payment/payment_verify_result.dart';
import '../../presentation/utility/api_reponse.dart';

abstract class PaymentRepository {
  Future<ApiResponse<PaymentOrder>> createOrder(double amount);

  Future<ApiResponse<PaymentVerifyResult>> verifyPayment({
    required String orderId,
    required String paymentId,
    required String signature,
  });
}
