
class LocalService {
  get SharedPreferences => null;

  Future saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString('token', token);
  }

  Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('token');
  }

  Future logout() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.remove('token');
  }
}
