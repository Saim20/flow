import 'package:flutter/material.dart';

class CreateProjectView extends StatefulWidget {
  const CreateProjectView({super.key});

  static const routeName = '/create_project';
  @override
  State<CreateProjectView> createState() => _CreateProjectViewState();
}

class _CreateProjectViewState extends State<CreateProjectView> {
  final TextEditingController nameController = TextEditingController();
  String selectedProject = 'Project 1';
  String selectedDepartment = 'Department 1';
  String selectedPriority = 'Priority 1';
  DateTime? deadline;
  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}
