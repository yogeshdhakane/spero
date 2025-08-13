import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart'; // use kDebugMode here
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../repositories/auth_repository.dart';
import '../../../utils/utils.dart';
import '../routes/routes_name.dart';

class LoginViewmodel extends ChangeNotifier {
  // Declare AuthRepository create object
  final AuthRepository _authRepository = AuthRepository();

  // Declare loading
  bool _loading = false;
  bool get loading => _loading;

  setLoading(bool value) {
    _loading = value;
    notifyListeners();
  }

  Future<void> loginApi(dynamic body, BuildContext context) async {
    setLoading(true);
    try {
      final response = await _authRepository.loginApi(body);
      setLoading(false);

      if (response['st'] == "100") {
        Utils.showSnackBar(context, response['msg'] ?? 'Login Success');

        if (response['data'] != null && response['data'].isNotEmpty) {
          var userData = response['data'][0];

          String userId = userData['id'].toString(); // ✅ FIXED HERE
          String token = userData['token'];

          // Save token and userId UserSession class
          final prefs = await SharedPreferences.getInstance();
          await prefs.setString('userId', userId);
          await prefs.setString('token', token);

          if (kDebugMode) {
            debugPrint("Login successful: $response");
            //
            print("Login Token saved: $token");
            print("Login User ID saved: $userId");
          }
          // Login Success Navigate DashBoard Screen
          Navigator.pushReplacementNamed(context, RouteNames.dashBoardScreen);
        } else {
          Utils.showFlushBar(context, 'Invalid user data');
        }
      } else {
        Utils.showFlushBar(context, response['msg'] ?? 'Login failed');
        if (kDebugMode) debugPrint("Login failed: $response");
      }
    } catch (error) {
      setLoading(false);
      Utils.showFlushBar(context, error.toString());
      if (kDebugMode) debugPrint("Login error: $error");
    }
  }
}
