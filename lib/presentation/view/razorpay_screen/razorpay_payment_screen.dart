import 'package:flutter/material.dart';
import 'package:flutter_backend/presentation/view/razorpay_screen/razorpay_payment_screen_controller.dart';

import '../../../core/service/dio_service.dart';
import '../../../data/repository/payment_repository_impl.dart';
import '../../../domain/usecase/payment_usecase.dart';

class RazorpayPaymentScreen extends StatefulWidget {
  const RazorpayPaymentScreen({super.key});

  @override
  State<RazorpayPaymentScreen> createState() => _RazorpayPaymentScreenState();
}

class _RazorpayPaymentScreenState extends State<RazorpayPaymentScreen> {
  late final RazorpayPaymentScreenController controller;
  final TextEditingController amountController =
      TextEditingController(text: "1");

  @override
  void initState() {
    super.initState();
    final repository = PaymentRepositoryImpl(DioService());
    final useCase = PaymentUseCase(repository: repository);
    controller = RazorpayPaymentScreenController(useCase: useCase);
  }

  @override
  void dispose() {
    controller.dispose();
    amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Payment')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: amountController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Amount (INR)'),
            ),
            const SizedBox(height: 24),

            // sirf button hi rebuild hoga jab isProcessing badle
            ValueListenableBuilder<bool>(
              valueListenable: controller.isProcessing,
              builder: (context, isProcessing, _) {
                return ElevatedButton(
                  onPressed: isProcessing
                      ? null
                      : () {
                          final amount =
                              double.tryParse(amountController.text) ?? 0;
                          controller.startPayment(
                            amount: amount,
                            appName: 'My App',
                            description: 'Order payment',
                          );
                        },
                  child: isProcessing
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Text('Pay Now'),
                );
              },
            ),
            const SizedBox(height: 16),

            // sirf status text hi rebuild hoga
            ValueListenableBuilder<String?>(
              valueListenable: controller.statusMessage,
              builder: (context, message, _) {
                if (message == null) return const SizedBox.shrink();
                return ValueListenableBuilder<bool?>(
                  valueListenable: controller.isVerified,
                  builder: (context, verified, __) {
                    final color = verified == null
                        ? Colors.grey
                        : (verified ? Colors.green : Colors.red);
                    return Text(message, style: TextStyle(color: color));
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
