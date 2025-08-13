import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../res/custum_textform_field.dart';
import '../res/round_button.dart';
import '../routes/routes_name.dart';
import '../viewmodel/singup_viewmodel.dart';

class SignUpScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => SignUpViewModel(), // Provide SignUpViewModel
      child: Consumer<SignUpViewModel>(
        // Consume SignUpViewModel
        builder: (context, signUpVM, _) {
          final size = MediaQuery.of(context).size;

          return Scaffold(
            resizeToAvoidBottomInset: true,
            body: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Form(
                // key: signUpVM.formKey,
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      SizedBox(height: size.height * 0.20), // ~140
                      Image.asset(
                        "assets/images/logo.png",
                        height: size.height * 0.08,
                      ),
                      SizedBox(height: size.height * 0.11), // ~42
                      // Mobile Number Input
                      CustomTextFormField(
                        label: 'Mobile Number',
                        // prefixIcon: const Icon(Icons.phone_android_sharp),
                        controller: signUpVM.mobileController,
                        // focusNode: signUpVM.mobileFocusNode,
                        keyboardType: TextInputType.phone,
                        hintText: "Mobile Number",
                        // onFieldSubmitted: (_) => Utils.changeFocus(
                        //   context,
                        //   signUpVM.mobileFocusNode,
                        //   signUpVM.emailFocusNode,
                        // ),
                      ),
                      SizedBox(height: size.height * 0.02),

                      // Email Input
                      CustomTextFormField(
                        label: 'Email',
                        // prefixIcon: const Icon(Icons.email),
                        controller: signUpVM.emailController,
                        // focusNode: signUpVM.emailFocusNode,
                        keyboardType: TextInputType.emailAddress,
                        // textInputAction: TextInputAction.next,
                        hintText: 'Email',
                      ),
                      SizedBox(height: size.height * 0.02),

                      // Promo Code Input (Optional)
                      CustomTextFormField(
                        label: 'Promo Code (Optional)',
                        // prefixIcon: const Icon(Icons.card_giftcard),
                        controller: signUpVM.promoController,
                        hintText: 'Promo Code (Optional)',
                        // textInputAction: TextInputAction.done,
                      ),
                      SizedBox(height: size.height * 0.02),

                      // Sign Up Button
                      RoundButton(
                        width: size.width * 0.35,
                        title: "SIGN UP",
                        color: Colors.pink,
                        loading: signUpVM.loading,
                        onPress: () => signUpVM.validateAndProceed(context),
                      ),
                      SizedBox(height: size.height * 0.025), // ~21
                      // Login Redirect Text
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text("Already have an account?"),
                          SizedBox(width: size.width * 0.08), // ~40
                          TextButton(
                            onPressed: () {
                              Navigator.pushNamed(
                                context,
                                RouteNames.loginScreen,
                              );
                            },
                            child: const Text("Login"),
                          ),
                        ],
                      ),
                    ],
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
