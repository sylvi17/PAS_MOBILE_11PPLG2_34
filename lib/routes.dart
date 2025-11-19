import 'package:get/get.dart';
import 'pages/splash_pages.dart';
import 'pages/login_pages.dart';
import 'pages/register_pages.dart';
import 'pages/home_pages.dart';
import 'pages/favorite_pages.dart';
import 'pages/profile_pages.dart';

final routes = [
  GetPage(name: '/splash', page: () => SplashPages()),
  GetPage(name: '/login', page: () => LoginPages()),
  GetPage(name: '/register', page: () => RegisterPages()),
  GetPage(name: '/home', page: () => HomePages()),
  GetPage(name: '/favorite', page: () => FavoritePages()),
  GetPage(name: '/profile', page: () => ProfilePages()),
];
