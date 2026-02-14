import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:device_preview_plus/device_preview_plus.dart';
import 'package:wallet_ui_pro/screen/home_screen.dart';

void main() => runApp(
  DevicePreview(
    enabled: !kReleaseMode,
    builder: (context) => MyApp(), // Wrap your app
  ),
);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      locale: DevicePreview.locale(context),
      builder: DevicePreview.appBuilder,
      title: 'Wallet UI',
      theme: ThemeData(
          useMaterial3: true,
        fontFamily: 'poppins',
        colorScheme: ColorScheme.fromSeed(seedColor:Colors.purple ),

      ),

      home: const HomeScreen()
    );
  }
}

