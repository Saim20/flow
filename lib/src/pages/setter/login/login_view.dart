// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:upturn_linker/functions/image_error_builder.dart';
import 'package:upturn_linker/src/controllers/auth_controller.dart';
import 'package:upturn_linker/src/helpers/result_processor.dart';
import 'package:upturn_linker/src/helpers/validators.dart';
import 'package:upturn_linker/src/pages/setter/login/forgot_password/forgot_password_view.dart';
import 'package:upturn_linker/src/pages/setter/login/signup/sign_up_view.dart';
import 'package:upturn_linker/src/widgets/loading_button.dart';
import 'package:upturn_linker/src/widgets/logo.dart';

class LoginView extends StatefulWidget {
  const LoginView({
    super.key,
    required this.authController,
  });

  static const routeName = '/';

  final AuthController authController;

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  bool showPassword = false;

  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Form(
          key: formKey,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 50),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.all(10.0),
                  child: Logo(),
                ),
                AutofillGroup(
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: TextFormField(
                          controller: emailController,
                          autofillHints: const [AutofillHints.email],
                          decoration: const InputDecoration(
                            hintText: 'Email',
                          ),
                          validator: emailValidator,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: TextFormField(
                          keyboardType: TextInputType.visiblePassword,
                          obscureText: !showPassword,
                          autofillHints: const [AutofillHints.password],
                          controller: passwordController,
                          decoration: InputDecoration(
                            hintText: 'Password',
                            errorMaxLines: 3,
                            suffixIcon: IconButton(
                              onPressed: () {
                                setState(() {
                                  showPassword = !showPassword;
                                });
                              },
                              icon: Icon(!showPassword
                                  ? Icons.visibility_off
                                  : Icons.visibility),
                            ),
                          ),
                          validator: passwordValidator,
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          TextButton(
                            onPressed: () {
                              Navigator.of(context)
                                  .pushNamed(ForgotPasswordView.routeName);
                            },
                            child: const Text('Forgot password?'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Column(
                  children: [
                    LoadingButton(
                      onPressed: () async {
                        if (formKey.currentState!.validate()) {
                          TextInput.finishAutofillContext();
                          String result = await widget.authController.signIn(
                            email: emailController.text,
                            password: passwordController.text,
                          );

                          resultProcessor(
                            result: result,
                            context: context,
                            successMessage: 'Sign in successful',
                          );
                        }
                      },
                      child: const Text('Sign in'),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    const Center(child: Text('Or')),
                    const SizedBox(
                      height: 10,
                    ),
                    // Google sign in
                    ElevatedButton.icon(
                      onPressed: () {
                        widget.authController.signInWithGoogle();
                      },
                      style: const ButtonStyle(
                          backgroundColor:
                              MaterialStatePropertyAll(Colors.white)),
                      icon: Image.asset(
                        'assets/images/google.png',
                        height: 35,
                        width: 35,
                        errorBuilder: imageErrorBuilder,
                      ),
                      label: const Text('Sign in with Google'),
                    ),
                    const SizedBox(
                      height: 30,
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.only(bottom: 70),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text('Don\'t have an account?'),
                      TextButton(
                        onPressed: () {
                          Navigator.of(context).pushNamed(SignUpView.routeName);
                        },
                        style: ButtonStyle(
                          foregroundColor: MaterialStatePropertyAll(
                            Theme.of(context).colorScheme.primary,
                          ),
                        ),
                        child: const Text('Sign up'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          )),
    );
  }
}
