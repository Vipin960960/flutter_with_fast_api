import 'package:flutter/material.dart';
import 'package:flutter_backend/presentation/utility/navigation_service.dart';
import 'package:flutter_backend/presentation/view/home_screen/home_screen.dart';

import '../../../domain/usecase/common_usecase.dart';
import 'splash_screen.dart';

class SplashScreenController {
  final DjangoSplashScreenState state;
  CommonUseCase useCase;
  String? loginResponse;

  SplashScreenController(this.state, this.useCase);

  void setState() {
    state.updateCounter();
  }

  Future<void> initState() async {
    await Future.delayed(const Duration(seconds: 1));
    await Navigator.push(
      NavigationService.context!,
      MaterialPageRoute(
        builder: (builder) => const HomeScreen(),
      ),
    );

    // final response = await useCase.appLogin("vipinji", "mypassword");
    // if (response.isSuccess) {
    //   loginResponse = response.data!;
    //   await Navigator.push(
    //     NavigationService.context!,
    //     MaterialPageRoute(
    //       builder: (builder) => const HomeScreen(),
    //     ),
    //   );
    // } else {
    //   loginResponse = "Error while Sign in";
    //   ToastUtils.error(response.error!);
    // }
    // setState();
  }
}
