// ignore_for_file: use_build_context_synchronously

import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:third_eye/controllers/auth_controller.dart';
import 'package:third_eye/controllers/data_controller.dart';
import 'package:third_eye/helpers/result_processor.dart';
import 'package:third_eye/helpers/styles.dart';
import 'package:third_eye/models/member.dart';
import 'package:third_eye/models/project.dart';
import 'package:third_eye/widgets/loading_button.dart';
import 'package:third_eye/widgets/multi_select_chip.dart';

class CreateProjectView extends StatefulWidget {
  const CreateProjectView({super.key, this.project});

  static const routeName = '/create_project';

  final Project? project;

  @override
  State<CreateProjectView> createState() => _CreateProjectViewState();
}

class _CreateProjectViewState extends State<CreateProjectView> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController milestoneController = TextEditingController();
  String? selectedProcess;
  String? selectedStage;
  String? selectedDepartment;
  Member? selectedLead;
  List<Member> selectedEmployees = [];
  List<String> milestones = [];
  bool isLoading = false;
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  void initState() {
    if (widget.project != null) {
      nameController.text = widget.project!.name;
      descriptionController.text = widget.project!.description;
      selectedProcess = widget.project!.processId;
      selectedStage = widget.project!.currentStage;
      selectedDepartment = widget.project!.department;
      selectedLead = widget.project!.lead;
      selectedEmployees = widget.project!.employees;
      selectedEmployees.add(selectedLead!);
      milestones = widget.project!.milestones;
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:
            Text(widget.project == null ? 'Create Project' : 'Update Project'),
      ),
      body: Form(
        key: formKey,
        child: ListView(
          padding: EdgeInsets.symmetric(horizontal: defaultPadding),
          children: [
            TextFormField(
              controller: nameController,
              decoration: const InputDecoration(hintText: 'Project Name'),
              validator: (value) {
                if (value?.isEmpty ?? true) {
                  return 'Please enter a project name';
                }
                return null;
              },
            ),
            const SizedBox(height: 20),
            TextFormField(
              controller: descriptionController,
              decoration: const InputDecoration(hintText: 'Description'),
              maxLines: 3,
              validator: (value) {
                if (value?.isEmpty ?? true) {
                  return 'Please enter a description';
                }
                return null;
              },
            ),
            const SizedBox(height: 20),
            const Padding(
              padding: EdgeInsets.fromLTRB(8, 8, 8, 8),
              child: Text('Department', style: TextStyle(fontSize: 16)),
            ),
            DropdownButtonFormField<String>(
              value: selectedDepartment,
              decoration: const InputDecoration(hintText: 'Department'),
              validator: (value) {
                if (value == null) {
                  return 'Please select a department';
                }
                return null;
              },
              items: dataController.departments.map((department) {
                return DropdownMenuItem(
                  value: department,
                  child: Text(department),
                );
              }).toList(),
              onChanged: (newValue) {
                setState(() {
                  selectedDepartment = newValue;
                });
              },
            ),
            const SizedBox(height: 20),
            MultiSelectChip(
              dataController.members.values.toList(),
              onSelectionChanged: (selectedList) {
                setState(() {
                  selectedEmployees = selectedList;
                  if (!selectedEmployees.contains(selectedLead)) {
                    selectedLead = null;
                  }
                });
              },
              selectedChoices: selectedEmployees,
              text: "Select Employees",
            ),
            const SizedBox(height: 20),
            DropdownButtonFormField<String>(
              value: selectedLead?.id,
              decoration:
                  const InputDecoration(hintText: 'Project Lead (Optional)'),
              items: (selectedEmployees).map((member) {
                return DropdownMenuItem(
                  value: member.id,
                  child: Text(member.name),
                );
              }).toList(),
              onChanged: (String? newValue) {
                setState(() {
                  selectedLead = newValue != null
                      ? dataController.members[newValue]
                      : null;
                });
              },
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: milestoneController,
                    decoration: const InputDecoration(hintText: 'Milestone'),
                    validator: (value) {
                      if (milestones.isEmpty) {
                        return 'Please enter at least one milestone';
                      }
                      if (value?.isEmpty ?? true) {
                        return 'Please enter a milestone';
                      }
                      return null;
                    },
                  ),
                ),
                const SizedBox(width: 10),
                IconButton.filled(
                  color: Colors.white,
                  onPressed: () {
                    if (milestoneController.text.isEmpty) {
                      formKey.currentState!.validate();
                      return;
                    }
                    setState(() {
                      if (!milestones
                          .contains(milestoneController.text.trim())) {
                        milestones.add(milestoneController.text.trim());
                      }
                      milestoneController.clear();
                    });
                  },
                  icon: const Icon(Icons.add),
                ),
              ],
            ),
            const SizedBox(height: 20),
            // List tiles for milestones
            ReorderableListView(
              onReorder: (oldIndex, newIndex) {
                log('Old Index: $oldIndex, New Index: $newIndex');
                if (newIndex > oldIndex) {
                  newIndex--;
                }
                setState(() {
                  String temp = milestones[newIndex];
                  milestones[newIndex] = milestones[oldIndex];
                  milestones[oldIndex] = temp;
                });
              },
              shrinkWrap: true,
              children: milestones.map((milestone) {
                return ListTile(
                  key: ValueKey(milestone),
                  title: Text(milestone),
                  trailing: IconButton(
                    onPressed: () {
                      setState(() {
                        milestones.remove(milestone);
                      });
                    },
                    icon: const Icon(Icons.delete),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 30),
            LoadingButton(
              style: defaultBlueElevatedButtonStyle,
              onPressed: () async {
                if (widget.project == null) {
                  await submit(context);
                }else{
                  // ? Ask for confirmation before updating
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: const Text('Update Project'),
                      content: const Text('Are you sure you want to update this project?'),
                      actions: [
                        TextButton(
                          onPressed: () {
                            context.pop();
                          },
                          child: const Text('Cancel'),
                        ),
                        TextButton(
                          onPressed: () async {
                            await submit(context);
                          },
                          child: const Text('Confirm'),
                        ),
                      ],
                    ),
                  );
                }
              },
              child: const Text('Confirm'),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Future<void> submit(BuildContext context) async {
    if (formKey.currentState!.validate()) {
      if (selectedLead != null) {
        selectedEmployees.remove(selectedLead);
      }
      Project project = Project(
        id: widget.project?.id,
        name: nameController.text.trim(),
        description: descriptionController.text.trim(),
        employees: selectedEmployees,
        lead: selectedLead,
        milestones: milestones,
        department: selectedDepartment,
        processId: selectedProcess,
        currentStage: selectedStage,
        uid: authController.user!.uid,
        startDate: DateTime.now(),
      );

      String result;
      if (widget.project == null) {
        result = await dataController.uploadProject(project);
        if (result == 'failed') {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Failed to create project')),
          );
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Project created successfully')),
          );
          context.pop();
        }
      } else {
        result = await dataController.updateProject(project);
        resultProcessor(
          result: result,
          successMessage: 'Successfully updated Project',
          context: context,
        );
        context.pop();
      }
    }
  }
}
