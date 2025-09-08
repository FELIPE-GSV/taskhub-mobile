import 'package:flutter/material.dart';
import 'package:taskhub_mobile/screens/groups_screen/groups_screen.dart';
import 'package:taskhub_mobile/screens/home_screen/home_screen.dart';
import 'package:taskhub_mobile/screens/profile_screen/profile_screen.dart';
import 'package:taskhub_mobile/screens/tasks_screen/tasks_screen.dart';

class AppRoutes {
  static final String home = '/home';
  static final String login = '/login';
  static final String register = '/register';
}

class WidgetRoutes {
  List<Widget> listWidgetsSiscme = [
    HomeScreen(),
    TasksScreen(),
    GroupsScreen(),
    ProfileScreen(),
  ];
}
