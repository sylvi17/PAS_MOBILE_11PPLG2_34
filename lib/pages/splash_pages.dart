import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../services/local_service.dart';

class SplashPages extends StatelessWidget {
  final local = LocalService();

  @override
  Widget build(BuildContext context) {
    Future.delayed(Duration(seconds: 2), () async {
      final token = await local.getToken();
      if (token == null) {
        Get.offAllNamed('/login');
      } else {
        Get.offAllNamed('/home');
      }
    });

    return Scaffold(
      body: Center(child: CircularProgressIndicator()),
    );
  }
}
