import 'package:flutter/material.dart';
import 'package:project_mvvm/util/routes/routes_name.dart';
import 'package:project_mvvm/view/splash_view.dart';
import 'package:project_mvvm/view_model/Signup_View.dart';
import 'package:project_mvvm/view/home_screen.dart';
import 'package:project_mvvm/view/login_screen.dart';

class Routes {
  static Route<dynamic> generateRoutes(RouteSettings settings) {
    final argum = settings.arguments;
    switch (settings.name) {
      case RoutesName.splash:
        return MaterialPageRoute(
            builder: (BuildContext context) => const SplashView());

      case RoutesName.home:
        return MaterialPageRoute(
            builder: (BuildContext context) => const HomeScreen());
      case RoutesName.login:
        return MaterialPageRoute(
            builder: (BuildContext Context) => const LoginScreen());
      case RoutesName.Signup:
        return MaterialPageRoute(
            builder: (BuildContext Context) => const SignupView());

      default:
        return MaterialPageRoute(builder: (_) {
          return const Scaffold(
            body: Center(
              child: Text("No route define"),
            ),
          );
        });
    }
  }
}
