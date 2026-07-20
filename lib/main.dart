import 'package:flutter/material.dart';
import 'package:flutter_backend/presentation/utility/navigation_service.dart';
import 'package:flutter_backend/presentation/view/splash/splash_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Backend',
      navigatorKey: NavigationService.navigatorKey,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const DjangoSplashScreen(),
      // home: const DjangoSplashScreen(),
      // home: const GetDataScreen(),
    );
  }
}
