import 'package:flutter/material.dart';
import 'package:flutter_backend/core/constants/app_font_size.dart';
import 'package:flutter_backend/core/service/app_services_instances.dart';
import 'package:flutter_backend/core/theme/app_text_style.dart';

import 'splash_screen_controller.dart';

class DjangoSplashScreen extends StatefulWidget {
  const DjangoSplashScreen({super.key});

  @override
  State<DjangoSplashScreen> createState() => DjangoSplashScreenState();
}

class DjangoSplashScreenState extends State<DjangoSplashScreen> {
  late SplashScreenController splashController;
  @override
  void initState() {
    splashController = SplashScreenController(this, commonUseCase);
    splashController.initState();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Text(
            "Please wait...",
            style: AppTextStyle.getMedium(fontSize: AppFontSize.titleLarge),
          ),
        ),
      ),
    );
  }

  void updateCounter() {
    setState(() {});
  }
}
