import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:third_eye/src/controllers/auth/auth_controller.dart';
import 'package:third_eye/src/pages/setter/setter.dart';

class ProfileView extends StatefulWidget {
  const ProfileView({super.key, required this.authController});

  static const routeName = '/profile';

  final AuthController authController;

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
        listenable: widget.authController,
        builder: (context, child) {
          return Scaffold(
            body: widget.authController.user == null
                ? const Center(
                    child: CircularProgressIndicator(),
                  )
                : Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 40),
                    child: ListView(
                      children: [
                        Column(
                          children: [
                            CircleAvatar(
                              radius: 30,
                              foregroundImage:
                                  widget.authController.user!.profilePicture,
                            ),
                            ListTile(
                              title: Text(
                                widget.authController.user!.fullname,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 20,
                                ),
                              ),
                              dense: true,
                            ),
                            Text(
                              widget.authController.user!.email,
                              textAlign: TextAlign.center,
                            )
                          ],
                        ),
                        ListTile(
                          title: const Text('Phone Number'),
                          subtitle: Text(
                              widget.authController.user!.phoneNumber ??
                                  'No phone number provided'),
                        ),
                        ListTile(
                          title: const Text('Role'),
                          subtitle: Text(widget.authController.user!.role),
                        ),
                        if (widget.authController.user!.company != null)
                          ListTile(
                            title: const Text('Company'),
                            subtitle:
                                Text(widget.authController.user!.company!),
                          ),
                        // ! LOGOUT
                        ListTile(
                          title: const Text(
                            'Logout',
                            style: TextStyle(color: Colors.red),
                          ),
                          onTap: () {
                            widget.authController.signOut();
                            context.go(Setter.routeName);
                          },
                        ),
                      ],
                    ),
                  ),
          );
        });
  }
}
