import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/auth_controller.dart';

class RegisterPages extends StatelessWidget {
  final auth = Get.put(AuthController());

  final userC = TextEditingController();
  final passC = TextEditingController();
  final nameC = TextEditingController();
  final emailC = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Register")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: userC, decoration: InputDecoration(labelText: "Username")),
            TextField(controller: passC, decoration: InputDecoration(labelText: "Password")),
            TextField(controller: nameC, decoration: InputDecoration(labelText: "Full Name")),
            TextField(controller: emailC, decoration: InputDecoration(labelText: "Email")),
            SizedBox(height: 20),
            Obx(() => auth.loading.value
                ? CircularProgressIndicator()
                : ElevatedButton(
                    onPressed: () async {
                      await auth.doRegister(
                        userC.text, passC.text, nameC.text, emailC.text,
                      );
                      Get.back();
                    },
                    child: Text("Register"),
                  )),
          ],
        ),
      ),
    );
  }
}
