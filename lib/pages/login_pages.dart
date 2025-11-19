import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/auth_controller.dart';

class LoginPages extends StatelessWidget {
  final auth = Get.put(AuthController());

  final userC = TextEditingController();
  final passC = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Login")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: userC, decoration: InputDecoration(labelText: "Username")),
            TextField(controller: passC, decoration: InputDecoration(labelText: "Password"), obscureText: true),
            SizedBox(height: 20),
            Obx(() => auth.loading.value
                ? CircularProgressIndicator()
                : ElevatedButton(
                    onPressed: () => auth.doLogin(userC.text, passC.text),
                    child: Text("Login"),
                  )),
            TextButton(
              onPressed: () => Get.toNamed('/register'),
              child: Text("Belum punya akun? Daftar Sekarang!!"),
            )
          ],
        ),
      ),
    );
  }
}
