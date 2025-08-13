import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../res/custum_textform_field.dart';
import '../res/round_button.dart';
import '../viewmodel/login_viewmodel.dart';
import '../../../utils/utils.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    final _usernameController = TextEditingController();
    final _passwordController = TextEditingController();
    final ValueNotifier<bool> _obscurePassword = ValueNotifier<bool>(true);
    final _formKey = GlobalKey<FormState>();

    return ChangeNotifierProvider(
      create: (_) => LoginViewmodel(),
      child: Consumer<LoginViewmodel>(
        builder: (context, viewModel, _) {
          return Scaffold(
            body: SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(21),
                child: SingleChildScrollView(
                  child: Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        SizedBox(height: height * 0.15),
                        Image.asset("assets/images/logo.png"),
                        SizedBox(height: height * 0.08),

                        // Username TextField
                        CustomTextFormField(
                          // prefixIcon: const Icon(Icons.phone, color: Colors.pink),
                          label: 'Mobile Number',
                          controller: _usernameController,
                          hintText: "Mobile Number",
                          keyboardType: TextInputType.phone,
                        ),
                        SizedBox(height: 20),

                        // Password TextField with Visibility Toggle
                        ValueListenableBuilder<bool>(
                          valueListenable: _obscurePassword,
                          builder: (context, value, _) {
                            return CustomTextFormField(
                              label: '',
                              // prefixIcon: const Icon(Icons.lock, color: Colors.pink),
                              suffixIcon: IconButton(
                                icon: Icon(
                                  value
                                      ? Icons.visibility_off
                                      : Icons.visibility,
                                ),
                                onPressed: () {
                                  _obscurePassword.value = !value;
                                },
                              ),
                              controller: _passwordController,
                              hintText: "Password",
                              keyboardType: TextInputType.text,
                            );
                          },
                        ),
                        SizedBox(height: 30),

                        // Login Button with Consumer to listen for viewmodel updates
                        RoundButton(
                          title: "LOGIN",
                          color: Colors.pink,
                          loading: viewModel.loading,
                          width: width * 0.6,
                          onPress: () {
                            if (_usernameController.text.isEmpty ||
                                _passwordController.text.isEmpty) {
                              Utils.showSnackBar(
                                context,
                                "All fields are required",
                              );
                            } else {
                              Map<String, dynamic> body = {
                                "username":
                                    "Richmee-${_usernameController.text}",
                                "password": _passwordController.text,
                                "otp": "1234",
                                "fcm_token": "",
                                "sub_br_code": "richmee1",
                                "app_name": "Richmee",
                                "change_source": "W",
                                "device_id":
                                    "ac0eff55-36da-5a1c-b7a6-8c321aea0d33",
                              };
                              viewModel.loginApi(body, context);
                            }
                          },
                        ),
                        SizedBox(height: 20),

                        // Navigation to signup screen
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text("Create a new account?"),
                            TextButton(
                              onPressed: () {
                                // Navigator.pushNamed(context, RouteNames.singupScreen);
                              },
                              child: const Text("Signup"),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
