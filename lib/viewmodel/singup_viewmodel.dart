import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../repositories/auth_repository.dart';
import '../../../utils/utils.dart';
import '../routes/routes_name.dart';

class SignUpViewModel extends ChangeNotifier {
  final AuthRepository _authRepository = AuthRepository();

  // Declare loading state
  bool _loading = false;
  bool get loading => _loading;

  setLoading(bool value) {
    _loading = value;
    notifyListeners();
  }

  // Controllers for user inputs
  final mobileController = TextEditingController();
  final emailController = TextEditingController();
  final promoController = TextEditingController();

  final mobileFocusNode = FocusNode();
  final emailFocusNode = FocusNode();

  // API call to validate and sign up the user
  Future<void> signupApi(
    BuildContext context,
    Map<String, dynamic> body,
  ) async {
    setLoading(true);
    try {
      final response = await _authRepository.singUpApi(body);
      setLoading(false);

      if (response['st'] == "100") {
        Utils.showSnackBar(context, response['msg'] ?? 'Sign Up Successully');

        if (response['data'] != null && response['data'].isNotEmpty) {
          var userData = response['data'][0];

          // Navigate to OTP screen (or another screen after sign up)
          // Navigator.pushReplacementNamed(context, RouteNames.otpScreen);
        } else {
          Utils.showFlushBar(context, 'Invalid user data');
        }
      } else {
        Utils.showFlushBar(context, response['msg'] ?? 'SignUp failed');
        if (kDebugMode) debugPrint("SignUp failed: $response");
      }
    } catch (error) {
      setLoading(false);
      Utils.showFlushBar(context, error.toString());
      if (kDebugMode) debugPrint("SignUp error: $error");
    }
  }

  // Validate the form before API call
  Future<void> validateAndProceed(BuildContext context) async {
    final String mobile = mobileController.text.trim();
    final String email = emailController.text.trim();
    final String promo = promoController.text.trim();

    if (mobile.isEmpty) {
      Utils.showToast(context, "Mobile number is required");
      return;
    }
    if (mobile.length != 10) {
      Utils.showToast(context, "Enter a valid 10-digit mobile number");
      return;
    }
    if (email.isEmpty) {
      Utils.showToast(context, "Email is required");
      return;
    }
    final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
    if (!emailRegex.hasMatch(email)) {
      Utils.showToast(context, "Enter a valid email address");
      return;
    }

    // Prepare data to send to API
    Map<String, dynamic> body = {
      'mobile': mobile,
      'email': email,
      'promoCode': promo,
    };

    // Call API after validation
    await signupApi(context, body);
  }

  // Dispose controllers
  void disposeControllers() {
    mobileController.dispose();
    emailController.dispose();
    promoController.dispose();
  }
}

// import 'package:flutter/material.dart';
// import '../../../repositories/auth_repository.dart';
// import '../../../utils/utils.dart';
// import '../routes/routes_name.dart';
//
// class SignUpViewModel extends ChangeNotifier {
//   final AuthRepository _authRepository = AuthRepository();
//   final formKey = GlobalKey<FormState>();
//
//   final mobileController = TextEditingController();
//   final emailController = TextEditingController();
//   final promoController = TextEditingController();
//
//   final mobileFocusNode = FocusNode();
//   final emailFocusNode = FocusNode();
//
//   // api response
//   String _mobile = "";
//   String get mobile => _mobile;
//
//   void setMobile(String value) {
//     _mobile = value;
//     notifyListeners();
//   }
//
//   // api loading
//   bool _isLoading = false;
//   bool get isLoading => _isLoading;
//
//   void setLoading(bool value) {
//     _isLoading = value;
//     notifyListeners();
//   }
//
//   Future<void> validateAndProceed(BuildContext context) async {
//     final String mobile = mobileController.text.trim();
//     final String email = emailController.text.trim();
//     final String promo = promoController.text.trim();
//
//     if (mobile.isEmpty) {
//       Utils.showToast(context, "Mobile number is required");
//       return;
//     }
//     if (mobile.length != 10) {
//       Utils.showToast(context, "Enter a valid 10-digit mobile number");
//       return;
//     }
//     if (email.isEmpty) {
//       Utils.showToast(context, "Email is required");
//       return;
//     }
//     final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
//     if (!emailRegex.hasMatch(email)) {
//       Utils.showToast(context, "Enter a valid email address");
//       return;
//     }
//
//     // validation pass proceed API call
//     await signupUser(context, mobile, email, promo);
//   }
//
//   Future<void> signupUser(
//     BuildContext context,
//     String mobile,
//     String email,
//     String promo,
//   ) async {
//     // final modelrequest = SignupModel(
//     //   subBrCode: AppConstants.subBrCode,
//     //   appName: AppConstants.appName,
//     //   mobile: mobile,
//     //   email: email,
//     //   promoCode: promo,
//     // );
//
//     setLoading(true); // Start loading
//
//     try {
//       final response = await _authRepository.singUpApi(modelrequest.toJson());
//       final status = response["st"] ?? "";
//       final message = response["msg"] ?? "Unknown response";
//       print("Response: $response");
//       final data = response["data"] ?? [];
//
//       if (status == "100") {
//         _mobile = data[0]["mobile"] ?? "";
//         print("_mobile number api is : $_mobile");
//         notifyListeners();
//         if (context.mounted) {
//           Utils.showFlushBar(context, message);
//           print("OTP Screen open successfully");
//
//           await Future.delayed(const Duration(seconds: 1));
//           // Navigate to OTP Screen
//           // Navigator.pushNamed(context, RouteNames.otpScreen);
//         }
//       } else {
//         if (context.mounted) {
//           print("Signup failed: $message");
//           Utils.showFlushBar(context, message);
//         }
//       }
//     } catch (e) {
//       print('An error occurred: $e');
//       if (context.mounted) {
//         Utils.showFlushBar(context, "Something went wrong 😔");
//       }
//     } finally {
//       setLoading(false); // Stop loading
//     }
//   }
//
//   void disposeControllers() {
//     mobileController.dispose();
//     emailController.dispose();
//     promoController.dispose();
//   }
// }
