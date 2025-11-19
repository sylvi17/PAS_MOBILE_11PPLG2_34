import 'package:dio/dio.dart';

class ApiService {
  final dio = Dio();

  Future<Response> register(Map data) async {
    return await dio.post(
      "https://mediadwi.com/api/latihan/register-user",
      data: data,
    );
  }

  Future<Response> login(Map data) async {
    return await dio.post(
      "https://mediadwi.com/api/latihan/login",
      data: data,
    );
  }

  Future<Response> getTVShows() async {
    return await dio.get("https://api.tvmaze.com/shows");
  }
}
