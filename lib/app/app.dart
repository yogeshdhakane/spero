import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../routes/route.dart';
import '../routes/routes_name.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Application',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      initialRoute:
          RouteNames.loginScreen, // Set the initial route to SplashScreen
      onGenerateRoute:
          Routes.generateRoute, // Link to your generateRoute function
      // home: MyHomePage(),
    );
  }
}
