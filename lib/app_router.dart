import 'package:flutter/material.dart';
import 'package:wanderly/ui/screen/auth/register_screen.dart';
import 'package:wanderly/ui/screen/auth/sign_in_screen.dart';
import 'package:wanderly/ui/screen/book/book_screen.dart';
import 'package:wanderly/ui/screen/detail/detail_screen.dart';
import 'package:wanderly/ui/screen/home/home_screen.dart';
import 'package:wanderly/ui/screen/splash/splash.dart';

class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      // Define your routes here
      case '/':
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case '/signin':
        return MaterialPageRoute(builder: (_) => const SignInScreen());
      case '/register':
        return MaterialPageRoute(builder: (_) => const RegisterScreen());
      case '/home':
        return MaterialPageRoute(builder: (_) => const HomeScreen());
      case '/detail':
        return MaterialPageRoute(builder: (_) => const DetailScreen());
      case '/book':
        return MaterialPageRoute(builder: (_) => const BookScreen());
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text('No route defined for ${settings.name}')),
          ),
        );
    }
  }
}
