import 'package:get/get.dart';
import '../services/api_service.dart';
import '../services/local_service.dart';

class AuthController extends GetxController {
  var loading = false.obs;
  final api = ApiService();
  final local = LocalService();

  Future doRegister(username, password, fullname, email) async {
    loading(true);
    final res = await api.register({
      "username": username,
      "password": password,
      "fullname": fullname,
      "email": email
    });
    loading(false);
    return res;
  }

  Future doLogin(username, password) async {
    loading(true);
    final res = await api.login({
      "username": username,
      "password": password,
    });

    if (res.data["token"] != null) {
      await local.saveToken(res.data["token"]);
      Get.offAllNamed('/home');
    }

    loading(false);
  }
}
