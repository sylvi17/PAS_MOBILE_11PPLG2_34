import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../services/local_service.dart';

class ProfilePages extends StatelessWidget {
  final local = LocalService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Profile")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 60,
              backgroundImage: NetworkImage(
                "back image",
              ),
            ),
            SizedBox(height: 20),
            Text("User Logged In", style: TextStyle(fontSize: 22)),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                await local.logout();
                Get.offAllNamed('/login');
              },
              child: Text("Logout"),
            )
          ],
        ),
      ),
    );
  }
}


