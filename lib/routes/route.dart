import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:spero/routes/routes_name.dart';

class Routes {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case RouteNames.loginScreen:
      // return CupertinoPageRoute(builder: (_) => LoginScreen());
      case RouteNames.registerScreen:
      // return CupertinoPageRoute(builder: (_) => DashBoardScreen());
      default:
        return CupertinoPageRoute(
          builder: (_) =>
              const Scaffold(body: Center(child: Text("No Route Found"))),
        );
    }
  }
}
