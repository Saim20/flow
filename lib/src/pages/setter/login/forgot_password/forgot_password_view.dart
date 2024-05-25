// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:third_eye/src/controllers/auth/auth_controller.dart';
import 'package:third_eye/src/helpers/result_processor.dart';
import 'package:third_eye/src/helpers/validators.dart';
import 'package:third_eye/src/pages/setter/setter.dart';
import 'package:third_eye/src/widgets/loading_button.dart';
import 'package:third_eye/src/widgets/logo.dart';

class ForgotPasswordView extends StatefulWidget {
  const ForgotPasswordView({
    super.key,
    required this.authController,
  });

  static const routeName = '/forgot-password';

  final AuthController authController;

  @override
  State<ForgotPasswordView> createState() => _ForgotPasswordViewState();
}

class _ForgotPasswordViewState extends State<ForgotPasswordView> {
  TextEditingController emailController = TextEditingController();

  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    emailController.dispose();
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
                      const Text(
                        'Enter your email address and we will send you a link to reset your password',
                      ),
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
                    ],
                  ),
                ),
                Column(
                  children: [
                    LoadingButton(
                      onPressed: () async {
                        if (formKey.currentState!.validate()) {
                          TextInput.finishAutofillContext();
                          String result = await widget.authController
                              .sendPasswordResetEmail(
                            email: emailController.text,
                          );

                          resultProcessor(
                            result: result,
                            context: context,
                            successMessage: 'Password reset e-mail sent',
                          );
                        }
                      },
                      child: const Text('Send E-mail'),
                    ),
                    TextButton(
                      onPressed: () {
                        context.go(Setter.routeName);
                      },
                      child: const Text('Back to login'),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 70,
                ),
              ],
            ),
          )),
    );
  }
}
