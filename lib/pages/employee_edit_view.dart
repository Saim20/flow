import 'package:flow/helpers/result_processor.dart';
import 'package:flow/helpers/styles.dart';
import 'package:flow/models/member.dart';
import 'package:flow/services/data/data_controller.dart';
import 'package:flow/widgets/loading_button.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class EmployeeEditView extends StatefulWidget {
  const EmployeeEditView({
    super.key,
    required this.member,
  });

  static const routeName = '/employee_edit';
  final Member member;

  @override
  State<EmployeeEditView> createState() => _EmployeeEditViewState();
}

class _EmployeeEditViewState extends State<EmployeeEditView> {
  // Text editing controllers
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController departmentController = TextEditingController();

  // Form key
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  void initState() {
    nameController.text = widget.member.name;
    emailController.text = widget.member.email;
    departmentController.text = widget.member.department;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Padding(
        padding: const EdgeInsets.all(defaultPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Name',
              style: TextStyle(
                fontSize: 22.0,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8.0),
            TextFormField(
              controller: nameController,
              decoration: const InputDecoration(
                hintText: 'Name',
              ),
              validator: (value) {
                if (value!.isEmpty) {
                  return 'Please enter a name';
                }
                return null;
              },
            ),
            const SizedBox(height: 12.0),
            const Text(
              'E-mail',
              style: TextStyle(
                fontSize: 22.0,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8.0),
            TextFormField(
              controller: emailController,
              decoration: const InputDecoration(
                hintText: 'E-mail',
              ),
              validator: (value) {
                if (value!.isEmpty) {
                  return 'Please enter an email';
                }
                return null;
              },
            ),
            const SizedBox(height: 12.0),
            const Text(
              'Department',
              style: TextStyle(
                fontSize: 22.0,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8.0),
            TextFormField(
              controller: departmentController,
              decoration: const InputDecoration(
                hintText: 'Department',
              ),
              validator: (value) {
                if (value!.isEmpty) {
                  return 'Please enter a department';
                }
                return null;
              },
            ),
            const SizedBox(height: 12.0),
            LoadingButton(
              onPressed: () async {
                if (formKey.currentState!.validate()) {
                  final updatedMember = Member(
                    name: nameController.text,
                    email: emailController.text,
                    department: departmentController.text,
                    id: widget.member.id,
                    profilePictureUrl: widget.member.profilePictureUrl,
                  );
                  // Update the member
                  final result = await dataController.editUser(
                      id: widget.member.id, memberData: updatedMember);

                  resultProcessor(
                      result: result,
                      successMessage: 'Updated employee data',
                      context: context);
                      
                  context.pop();
                }
              },
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );
  }
}
