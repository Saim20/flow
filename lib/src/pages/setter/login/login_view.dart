// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:third_eye/src/helpers/image_error_builder.dart';
import 'package:third_eye/src/controllers/auth/auth_controller.dart';
import 'package:third_eye/src/helpers/responsiveness.dart';
import 'package:third_eye/src/helpers/result_processor.dart';
import 'package:third_eye/src/helpers/validators.dart';
import 'package:third_eye/src/pages/setter/login/forgot_password/forgot_password_view.dart';
import 'package:third_eye/src/pages/setter/login/signup/sign_up_view.dart';
import 'package:third_eye/src/theme.dart';
import 'package:third_eye/src/widgets/loading_button.dart';
import 'package:third_eye/src/widgets/logo.dart';
import 'package:third_eye/src/widgets/responsive_card.dart';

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
      body: Form(
          key: formKey,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 50),
            child: Transform.scale(
              scale: !isWideScreen(context) ? 1 : 1.35,
              child: ResponsiveCard(
                child: Column(
                  mainAxisAlignment: isWideScreen(context)
                      ? MainAxisAlignment.start
                      : MainAxisAlignment.spaceBetween,
                  mainAxisSize: isWideScreen(context)
                      ? MainAxisSize.min
                      : MainAxisSize.max,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (!isWideScreen(context))
                      const Padding(
                        padding: EdgeInsets.fromLTRB(10, 80, 10, 10),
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
                              validator: passwordValidatorLogin,
                            ),
                          ),
                          Column(
                            children: [
                              const SizedBox(height: 5),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  TextButton(
                                    onPressed: () {
                                      Navigator.of(context).pushNamed(
                                          ForgotPasswordView.routeName);
                                    },
                                    style: ButtonStyle(
                                      foregroundColor: MaterialStatePropertyAll(
                                        Theme.of(context).colorScheme.primary,
                                      ),
                                    ),
                                    child: const Text('Forgot password?'),
                                  ),
                                ],
                              ),
                              const SizedBox(
                                height: 30,
                              )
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
                              String result =
                                  await widget.authController.signIn(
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
                    Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 30),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text('Don\'t have an account?'),
                              TextButton(
                                onPressed: () {
                                  Navigator.of(context)
                                      .pushNamed(SignUpView.routeName);
                                },
                                // TODO convince to remove this shit
                                style: ButtonStyle(
                                  foregroundColor: MaterialStateProperty.all(
                                    textButtonColor,
                                  ),
                                ),
                                child: const Text('Sign up'),
                              ),
                            ],
                          ),
                        ),
                        if (!isWideScreen(context)) const SizedBox(height: 70),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          )),
    );
  }
}
