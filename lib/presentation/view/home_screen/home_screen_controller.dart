import 'package:flutter/material.dart';

import '../../../domain/usecase/common_usecase.dart';
import '../razorpay_screen/razorpay_payment_screen.dart';
import 'home_screen.dart';

class HomeScreenController {
  final HomeScreenState state;
  CommonUseCase useCase;
  String? loginResponse;

  HomeScreenController(this.state, this.useCase);

  void setState() {
    state.updateCounter();
  }

  Future<void> initState() async {}

  void onClickCrudApp(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (builder) => const RazorpayPaymentScreen(),
      ),
    );
  }
}
