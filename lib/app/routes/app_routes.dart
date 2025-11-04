import 'package:get/get.dart';
import '../pages/home_page.dart';
import '../pages/login_page.dart';
import '../pages/product_detail_page.dart';
import '../pages/profile_page.dart';
import '../pages/splash_page.dart';

class AppRoutes {
  static const SPLASH = '/';
  static const LOGIN = '/login';
  static const HOME = '/home';
  static const PRODUCT_DETAIL = '/product-detail';
  static const PROFILE = '/profile';

  static final routes = [
    GetPage(name: SPLASH, page: () => SplashPage()),
    GetPage(name: LOGIN, page: () => LoginPage()),
    GetPage(name: HOME, page: () => HomePage()),
    GetPage(name: PRODUCT_DETAIL, page: () => ProductDetailPage()),
    GetPage(name: PROFILE, page: () => ProfilePage()),
  ];
}