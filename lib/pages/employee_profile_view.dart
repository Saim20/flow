import 'package:flow/helpers/responsiveness.dart';
import 'package:flow/helpers/result_processor.dart';
import 'package:flow/helpers/styles.dart';
import 'package:flow/services/auth/auth_controller.dart';
import 'package:flow/services/data/data_controller.dart';
import 'package:flow/services/tasks_controller.dart';
import 'package:flow/widgets/loading_button.dart';
import 'package:flow/widgets/task_card.dart';
import 'package:flutter/material.dart';

class EmployeeProfileView extends StatefulWidget {
  const EmployeeProfileView({super.key});

  static const routeName = '/employee_profile';

  @override
  State<EmployeeProfileView> createState() => _EmployeeProfileViewState();
}

class _EmployeeProfileViewState extends State<EmployeeProfileView> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  late String department;
  late String designation;

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    if (authController.user != null) {
      initialize();
    }
    super.initState();
  }

  initialize() {
    _nameController.text = authController.user!.fullname;
    _emailController.text = authController.user!.email;
    _addressController.text = authController.user!.address ?? '';
    _phoneController.text = authController.user!.phoneNumber ?? '';
    department =
        authController.user!.department ?? dataController.departments[0];
    designation =
        authController.user!.designation ?? dataController.designations[0];
  }

  @override
  Widget build(BuildContext context) {
    if (authController.user == null ||
        dataController.departments.isEmpty ||
        dataController.designations.isEmpty) {
      Future.delayed(const Duration(seconds: 2), () {
        initialize();
        if (mounted) setState(() {});
      });
      return const Center(child: CircularProgressIndicator());
    }

    return ListView(
      children: [
        Form(
          key: _formKey,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: defaultPadding),
            child: SizedBox(
              width: isWideScreen(context) ? 500 : screenWidth(context),
              child: Column(
                children: [
                  const SizedBox(height: 20),
                  CircleAvatar(
                    radius: 50,
                    backgroundImage: authController.user!.profilePicture,
                  ),
                  const SizedBox(height: 20),
                  TextFormField(
                    controller: _nameController,
                    decoration: const InputDecoration(
                      hintText: 'Full Name',
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your name';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 20),
                  TextFormField(
                    controller: _emailController,
                    decoration: const InputDecoration(
                      hintText: 'Email',
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your email';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 20),
                  TextFormField(
                    controller: _addressController,
                    decoration: const InputDecoration(
                      hintText: 'Address',
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your address';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 20),
                  TextFormField(
                    controller: _phoneController,
                    decoration: const InputDecoration(
                      hintText: 'Phone Number',
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your phone number';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 20),
                  DropdownButtonFormField<String>(
                    value: department,
                    items: dataController.departments.map((e) {
                      return DropdownMenuItem(
                        value: e,
                        child: Text(e),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        department = value!;
                      });
                    },
                  ),
                  const SizedBox(height: 20),
                  DropdownButtonFormField<String>(
                    value: designation,
                    items: dataController.designations.map((e) {
                      return DropdownMenuItem(
                        value: e,
                        child: Text(e),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        designation = value!;
                      });
                    },
                  ),
                  const SizedBox(height: 20),
                  LoadingButton(
                    onPressed: () async {
                      if (_formKey.currentState!.validate()) {
                        final result = await dataController.updateProfile(
                          name: _nameController.text,
                          email: _emailController.text,
                          address: _addressController.text,
                          phone: _phoneController.text,
                          department: department,
                          designation: designation,
                        );

                        resultProcessor(
                          result: result,
                          successMessage: 'Profile updated',
                          context: context,
                        );
                      }
                    },
                    child: const Text('Update Profile'),
                  ),
                ],
              ),
            ),
          ),
        ),
        // * view all personal tasks
        const SizedBox(height: 20),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: defaultPadding),
          child: Text(
            'Ongoing Tasks',
            style: TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(height: 20),
        ListenableBuilder(
          listenable: tasksController,
          builder: (context, child) {
            final tasks = tasksController.getAllOngoingTasks();
            return ListView.builder(
              shrinkWrap: true,
              itemCount: tasks.length,
              itemBuilder: (context, index) {
                final task = tasks[index];
                return Padding(
                  padding: const EdgeInsets.fromLTRB(
                      defaultPadding, 5, defaultPadding, 5),
                  child: TaskCard(task: task),
                );
              },
            );
          },
        ),
        const SizedBox(height: 20),
      ],
    );
  }
}
