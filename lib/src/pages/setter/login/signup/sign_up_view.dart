// ignore_for_file: use_build_context_synchronously

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:third_eye/src/controllers/auth/auth_controller.dart';
import 'package:third_eye/src/helpers/responsiveness.dart';
import 'package:third_eye/src/helpers/result_processor.dart';
import 'package:third_eye/src/helpers/validators.dart';
import 'package:third_eye/src/pages/setter/login/login_view.dart';
import 'package:third_eye/src/theme.dart';
import 'package:third_eye/src/widgets/check_box_form_field.dart';
import 'package:third_eye/src/widgets/loading_button.dart';
import 'package:third_eye/src/widgets/logo.dart';
import 'package:third_eye/src/widgets/responsive_card.dart';

class SignUpView extends StatefulWidget {
  const SignUpView({
    super.key,
    required this.authController,
  });

  static const routeName = '/signup';

  final AuthController authController;

  @override
  State<SignUpView> createState() => _SignUpViewState();
}

class _SignUpViewState extends State<SignUpView> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  TextEditingController fullNameController = TextEditingController();
  TextEditingController phoneNumberController = TextEditingController();

  bool showPassword = false;
  bool acceptTerms = false;

  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Form(
        key: formKey,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 50),
          child: Transform.scale(
            scale: isWideScreen(context) ? 1.35 : 1,
            child: ResponsiveCard(
              child: Column(
                mainAxisAlignment: isWideScreen(context)
                    ? MainAxisAlignment.start
                    : MainAxisAlignment.spaceBetween,
                mainAxisSize:
                    isWideScreen(context) ? MainAxisSize.min : MainAxisSize.max,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (!isWideScreen(context))
                    const Padding(
                      padding: EdgeInsets.fromLTRB(10, 80, 10, 10),
                      child: Logo(),
                    ),
                  Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        child: TextFormField(
                          controller: emailController,
                          autofillHints: const [AutofillHints.email],
                          decoration: const InputDecoration(
                            hintText: 'Email',
                          ),
                          validator: emailValidator,
                        ),
                      ),
                      AutofillGroup(
                        child: Column(
                          children: [
                            LayoutBuilder(builder: (context, constraints) {
                              return Row(
                                children: [
                                  SizedBox(
                                    width: (constraints.maxWidth - 16) / 2,
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 8),
                                      child: TextFormField(
                                        controller: fullNameController,
                                        autofillHints: const [
                                          AutofillHints.email
                                        ],
                                        decoration: const InputDecoration(
                                          hintText: 'Full Name',
                                          errorMaxLines: 2,
                                        ),
                                        validator: (value) {
                                          if (value != null) {
                                            if (value.isEmpty) {
                                              return 'Full name is required';
                                            }
                                            return null;
                                          }
                                          return value;
                                        },
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 16),
                                  SizedBox(
                                    width: (constraints.maxWidth - 16) / 2,
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 8),
                                      child: TextFormField(
                                        controller: phoneNumberController,
                                        inputFormatters: [
                                          LengthLimitingTextInputFormatter(11),
                                          FilteringTextInputFormatter
                                              .digitsOnly,
                                        ],
                                        autofillHints: const [
                                          AutofillHints.email
                                        ],
                                        decoration: const InputDecoration(
                                          hintText: 'Phone Number',
                                          errorMaxLines: 2,
                                        ),
                                        validator: (value) {
                                          if (value != null) {
                                            if (value.isEmpty) {
                                              return 'Contact is required';
                                            } else if (!RegExp(r'^[0-9]{11}$')
                                                .hasMatch(value)) {
                                              return 'Invalid phone number';
                                            }
                                            return null;
                                          }
                                          return value;
                                        },
                                      ),
                                    ),
                                  ),
                                ],
                              );
                            }),
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 10),
                              child: TextFormField(
                                keyboardType: TextInputType.visiblePassword,
                                obscureText: showPassword,
                                autofillHints: const [AutofillHints.password],
                                controller: passwordController,
                                decoration: InputDecoration(
                                  hintText: 'Password',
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
                          ],
                        ),
                      ),
                      // Confirm password
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: TextFormField(
                          keyboardType: TextInputType.visiblePassword,
                          obscureText: showPassword,
                          autofillHints: const [AutofillHints.password],
                          controller: confirmPasswordController,
                          decoration: InputDecoration(
                            hintText: 'Confirm Password',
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
                          validator: (value) {
                            if (value != passwordController.text) {
                              return 'Passwords do not match';
                            }
                            return null;
                          },
                        ),
                      ),

                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: CheckboxFormField(
                          initialValue: acceptTerms,
                          onSaved: (newValue) {
                            acceptTerms = newValue!;
                          },
                          title: RichText(
                            maxLines: 2,
                            softWrap: true,
                            textAlign: TextAlign.justify,
                            text: TextSpan(
                              style: TextStyle(
                                  color: Theme.of(context)
                                      .textTheme
                                      .bodySmall!
                                      .color),
                              children: [
                                const TextSpan(text: 'I agree to the '),
                                TextSpan(
                                  text: 'Terms & Conditions ',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    decoration: TextDecoration.underline,
                                  ),
                                  recognizer: TapGestureRecognizer()
                                    ..onTap = () {
                                      // TODO implement
                                    },
                                ),
                                const TextSpan(text: 'and '),
                                TextSpan(
                                  text: 'Privacy Policy',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    decoration: TextDecoration.underline,
                                  ),
                                  recognizer: TapGestureRecognizer()
                                    ..onTap = () {
                                      // TODO implement
                                    },
                                ),
                              ],
                            ),
                          ),
                          validator: (value) {
                            if (!value!) {
                              return 'You must accept the terms and conditions';
                            }
                            return null;
                          },
                        ),
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: LoadingButton(
                      onPressed: () async {
                        if (formKey.currentState!.validate()) {
                          String result = await widget.authController.signUp(
                            email: emailController.text,
                            password: passwordController.text,
                            fullName: fullNameController.text,
                            phoneNumber: phoneNumberController.text,
                          );
                          resultProcessor(
                            result: result,
                            successMessage: 'Verify email to login',
                            context: context,
                          );
                          if (result == 'success') {
                            Navigator.of(context).pop();
                          } else {
                            ScaffoldMessenger.of(context)
                                .removeCurrentSnackBar();
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(result),
                              ),
                            );
                          }
                        }
                      },
                      child: const Text('Create Account'),
                    ),
                  ),
                  Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 30),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text('Already have an account?'),
                            TextButton(
                              onPressed: () {
                                Navigator.of(context).popUntil(
                                  (route) {
                                    return route.settings.name ==
                                        LoginView.routeName;
                                  },
                                );
                              },
                              // TODO convince to remove this shit
                              style: ButtonStyle(
                                foregroundColor: MaterialStateProperty.all(
                                  textButtonColor,
                                ),
                              ),
                              child: const Text('Login'),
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
        ),
      ),
    );
  }
}
