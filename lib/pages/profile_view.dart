import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flow/services/auth/auth_controller.dart';
import 'package:flow/pages/setter.dart';

class ProfileView extends StatefulWidget {
  const ProfileView({super.key});

  static const routeName = '/profile';

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
        listenable: authController,
        builder: (context, child) {
          return Scaffold(
            appBar: AppBar(
              leading: IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () {
                  context.pop();
                },
              ),
            ),
            body: authController.user == null
                ? const Center(
                    child: CircularProgressIndicator(),
                  )
                : Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 30),
                    child: ListView(
                      children: [
                        Column(
                          children: [
                            CircleAvatar(
                              radius: 30,
                              foregroundImage:
                                  authController.user!.profilePicture,
                            ),
                            ListTile(
                              title: Text(
                                authController.user!.fullname,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 20,
                                ),
                              ),
                              dense: true,
                            ),
                            Text(
                              authController.user!.email,
                              textAlign: TextAlign.center,
                            )
                          ],
                        ),
                        ListTile(
                          title: const Text('Phone Number'),
                          subtitle: Text(authController.user!.phoneNumber ??
                              'No phone number provided'),
                        ),
                        ListTile(
                          title: const Text('Role'),
                          subtitle: Text(authController.user!.role),
                        ),
                        if (authController.user!.company != null)
                          ListTile(
                            title: const Text('Company'),
                            subtitle: Text(authController.user!.company!),
                          ),
                        // ! LOGOUT
                        ListTile(
                          title: const Text(
                            'Logout',
                            style: TextStyle(color: Colors.red),
                          ),
                          onTap: () {
                            authController.signOut();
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
