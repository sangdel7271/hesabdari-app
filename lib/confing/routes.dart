import 'package:flutter/material.dart';
import '../screens/auth/login_screen.dart';
import '../screens/home/dashboard_screen.dart';
import '../screens/cities/cities_list_screen.dart';
import '../screens/fighters/fighters_list_screen.dart';
import '../screens/fighters/add_fighter_screen.dart';

class AppRoutes {
  static const String login = '/login';
  static const String dashboard = '/dashboard';
  static const String cities = '/cities';
  static const String fighters = '/fighters';
  static const String addFighter = '/add-fighter';

  static Map<String, WidgetBuilder> routes = {
    login: (context) => const LoginScreen(),
    dashboard: (context) => const DashboardScreen(),
    cities: (context) => const CitiesListScreen(),
    fighters: (context) {
      final city = ModalRoute.of(context)!.settings.arguments;
      return FightersListScreen(city: city as dynamic);
    },
    addFighter: (context) {
      final city = ModalRoute.of(context)!.settings.arguments;
      return AddFighterScreen(city: city as dynamic);
    },
  };
}