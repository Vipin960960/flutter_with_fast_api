import '../../core/constants/api_constants.dart';
import '../../core/service/dio_service.dart';
import '../../domain/repository/payment_repository.dart';
import '../../presentation/utility/api_reponse.dart';
import '../modal/payment/payment_order.dart';
import '../modal/payment/payment_verify_result.dart';

class PaymentRepositoryImpl implements PaymentRepository {
  final DioService dioService;

  PaymentRepositoryImpl(this.dioService);

  @override
  Future<ApiResponse<PaymentOrder>> createOrder(double amount) async {
    try {
      final response = await dioService.post(
        ApiConstants.createOrder,
        data: {'amount': amount},
      );
      return ApiResponse.success(PaymentOrder.fromJson(response.data));
    } catch (e) {
      return ApiResponse.error("Failed to create order: $e");
    }
  }

  @override
  Future<ApiResponse<PaymentVerifyResult>> verifyPayment({
    required String orderId,
    required String paymentId,
    required String signature,
  }) async {
    try {
      final response = await dioService.post(
        ApiConstants.verifyPayment,
        data: {
          'order_id': orderId,
          'payment_id': paymentId,
          'signature': signature,
        },
      );
      return ApiResponse.success(PaymentVerifyResult.fromJson(response.data));
    } catch (e) {
      return ApiResponse.error("Failed to verify payment: $e");
    }
  }
}
