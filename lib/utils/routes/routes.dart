import 'package:flutter/material.dart';
import '../../view/homePage/Youtube.dart';
import '../../view/search/search.dart';
import '../../web_admin/Auth/LoginPage.dart';
import '../../view/homePage/home_screen.dart';
import '../../view/onboard/onboarding_screen.dart';
import '../../web_admin/Admin.dart';
import '../../web_admin/about_web.dart';
import 'routes_name.dart';

class Routes {

  static Route<dynamic> generateRoute(RouteSettings settings){
    switch(settings.name){
      case RoutesName.onboardScreen:
        return MaterialPageRoute(builder: (context) => OnboardScreen());
      case RoutesName.homeScreen:
        return MaterialPageRoute(builder: (context) =>  HomeScreen());
      case RoutesName.adminScreen:
        return MaterialPageRoute(builder: (context) => const Admin());
      case RoutesName.aboutWeb:
        return MaterialPageRoute(builder: (context) =>  const AboutWeb());
      case RoutesName.loginScreen:
        return MaterialPageRoute(builder: (context) =>  const LoginScreen());
      case RoutesName.search:
        return MaterialPageRoute(builder: (context) =>  Search());
      case RoutesName.youtube:
        return MaterialPageRoute(builder: (context) =>  Youtube());

      default:
        return MaterialPageRoute(builder: (_) {
          return const Scaffold(
            body: Center(child: Text('No route defined')),
          );
        });
    }
  }

}

