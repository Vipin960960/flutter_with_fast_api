import 'package:flutter/material.dart';
import 'package:flutter_backend/core/service/app_services_instances.dart';
import 'package:flutter_backend/core/theme/app_text_style.dart';

import '../../../core/constants/app_font_size.dart';
import '../../../core/theme/app_colors.dart';
import 'home_screen_controller.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => HomeScreenState();
}

class HomeScreenState extends State<HomeScreen> {
  late HomeScreenController controller;
  @override
  void initState() {
    controller = HomeScreenController(this, commonUseCase);
    controller.initState();
    super.initState();
  }

  void updateCounter() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height,
          color: AppColors.grey300,
          padding: const EdgeInsets.all(8.0),
          child: Wrap(
            children: [
              NewButton(
                title: "Razorpay",
                function: () {
                  controller.onClickCrudApp(context);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class NewButton extends StatelessWidget {
  final String title;
  final void Function() function;
  const NewButton({super.key, required this.title, required this.function});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: function,
      child: Container(
        margin: const EdgeInsets.only(right: 10, top: 10),
        padding: const EdgeInsets.symmetric(
          vertical: 5,
          horizontal: 10,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: Colors.white,
        ),
        child: Text(
          title,
          style: AppTextStyle.getMedium(
              color: AppColors.airtelRed, fontSize: AppFontSize.microMedium),
        ),
      ),
    );
  }
}
