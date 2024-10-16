import 'dart:developer';

import 'package:flow/services/projects_controller.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flow/services/auth/auth_controller.dart';
import 'package:flow/services/data/data_controller.dart';
import 'package:flow/helpers/result_processor.dart';
import 'package:flow/helpers/styles.dart';
import 'package:flow/models/member.dart';
import 'package:flow/models/project.dart';
import 'package:flow/widgets/loading_button.dart';
import 'package:flow/widgets/multi_select_chip.dart';

class CreateProjectView extends StatefulWidget {
  const CreateProjectView({super.key, this.project});

  static const routeName = '/create-project';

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
  List<String> selectedDepartments = [];
  late List<String> allDepartments;
  String? selectedDepartment;
  Member? selectedLead;
  List<Member> selectedEmployees = [];
  List<String> milestones = [];
  Map<String, (DateTime, DateTime)> milestoneDeadlines = {};
  bool isLoading = false;

  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  void initState() {
    allDepartments = [...dataController.departments];
    selectedDepartment = allDepartments[0];
    if (widget.project != null) {
      nameController.text = widget.project!.name;
      descriptionController.text = widget.project!.description;
      selectedDepartments = widget.project!.departments;
      selectedLead = widget.project!.lead;
      selectedEmployees = widget.project!.employees;
      if (selectedLead != null) {
        selectedEmployees.add(selectedLead!);
      }
      milestones = widget.project!.milestones;

      allDepartments.removeWhere((element) {
        return selectedDepartments.contains(element);
      });
      selectedDepartment =
          allDepartments.isNotEmpty ? allDepartments.first : null;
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
          padding: const EdgeInsets.symmetric(horizontal: defaultPadding),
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
              child: Text('Departments', style: TextStyle(fontSize: 16)),
            ),
            Row(
              children: [
                Expanded(
                  child: DropdownButtonFormField<String>(
                    value: selectedDepartment,
                    decoration: const InputDecoration(hintText: 'Department'),
                    validator: (value) {
                      if (selectedDepartments.isEmpty) {
                        return 'Please select at least one department';
                      }
                      return null;
                    },
                    items: allDepartments.map((department) {
                      return DropdownMenuItem(
                        value: department,
                        child: Text(department),
                      );
                    }).toList(),
                    onChanged: (newValue) {
                      setState(() {
                        selectedDepartment = newValue!;
                      });
                    },
                  ),
                ),
                const SizedBox(width: 10),
                IconButton.filled(
                  color: Colors.white,
                  onPressed: allDepartments.isEmpty
                      ? null
                      : () {
                          setState(() {
                            allDepartments.remove(selectedDepartment);
                            selectedDepartments.add(selectedDepartment!);
                            selectedDepartment = allDepartments.isNotEmpty
                                ? allDepartments.first
                                : null;
                          });
                        },
                  icon: const Icon(Icons.add),
                ),
              ],
            ),
            const SizedBox(height: 10),
            ListView(
              shrinkWrap: true,
              children: selectedDepartments.map((department) {
                return ListTile(
                  title: Text(department),
                  trailing: IconButton(
                    onPressed: () {
                      setState(() {
                        selectedDepartment = department;
                        allDepartments.add(department);
                        selectedDepartments.remove(department);
                      });
                    },
                    icon: const Icon(Icons.delete),
                  ),
                );
              }).toList(),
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
            const SizedBox(height: 10),
            // ! Error text for no employees selected
            if (selectedEmployees.isEmpty)
              Padding(
                padding: const EdgeInsets.fromLTRB(8, 8, 8, 8),
                child: Text(
                  'Please select at least one employee',
                  style: TextStyle(fontSize: 12, color: Colors.red[800]),
                ),
              ),
            const SizedBox(height: 20),
            DropdownButtonFormField<String>(
              value: selectedLead?.id,
              decoration:
                  const InputDecoration(hintText: 'Project Lead (Optional)'),
              items: selectedEmployees.map((member) {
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
            const SizedBox(height: 10),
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
                return Milestone(
                    key: ValueKey(milestone),
                    milestone: milestone,
                    onDelete: (value) {
                      setState(() {
                        milestones.remove(value);
                      });
                    });
              }).toList(),
            ),
            const SizedBox(height: 30),
            LoadingButton(
              style: defaultBlueElevatedButtonStyle,
              onPressed: () async {
                if (widget.project == null) {
                  await submit(context);
                } else {
                  // ? Ask for confirmation before updating
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: const Text('Update Project'),
                      content: const Text(
                          'Are you sure you want to update this project?'),
                      actions: [
                        TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          child: const Text('Cancel'),
                        ),
                        TextButton(
                          onPressed: () async {
                            await submit(context);
                            Navigator.pop(context);
                            context.pop();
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
    if (formKey.currentState!.validate() && selectedEmployees.isNotEmpty) {
      if (selectedLead != null) {
        selectedEmployees
            .removeWhere((element) => element.id == selectedLead!.id);
      }
      Project project = Project(
        id: widget.project?.id,
        name: nameController.text.trim(),
        description: descriptionController.text.trim(),
        employees: selectedEmployees,
        lead: selectedLead,
        milestones: milestones,
        departments: selectedDepartments,
        uid: authController.user!.uid,
        startDate: DateTime.now(),
      );

      String result;
      if (widget.project == null) {
        result = await projectsController.uploadProject(project);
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
        result = await projectsController.updateProject(project);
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

class Milestone extends StatefulWidget {
  const Milestone({
    super.key,
    required this.milestone,
    required this.onDelete,
  });

  final String milestone;
  final Function(String milestone) onDelete;

  @override
  State<Milestone> createState() => _MilestoneState();
}

class _MilestoneState extends State<Milestone> {
  @override
  Widget build(BuildContext context) {
    return ListTile(
      key: ValueKey(widget.milestone),
      title: Text(widget.milestone),
      trailing: IconButton(
        onPressed: () {
          widget.onDelete(widget.milestone);
        },
        icon: const Icon(Icons.delete),
      ),
    );
  }
}
