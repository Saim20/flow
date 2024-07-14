// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:third_eye/controllers/data_controller.dart';
import 'package:third_eye/helpers/result_processor.dart';
import 'package:third_eye/helpers/styles.dart';
import 'package:third_eye/models/member.dart';
import 'package:third_eye/models/project.dart';
import 'package:third_eye/models/process.dart';
import 'package:third_eye/widgets/loading_button.dart';
import 'package:third_eye/widgets/multi_select_chip.dart';

class CreateClientView extends StatefulWidget {
  const CreateClientView({
    super.key,
    this.project,
    required this.process,
  });

  static const routeName = '/create_client';

  final Project? project;
  final Process process;

  @override
  State<CreateClientView> createState() => _CreateClientViewState();
}

class _CreateClientViewState extends State<CreateClientView> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController milestoneController = TextEditingController();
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
        title: Text(widget.project == null ? 'Create Client' : 'Update Client'),
      ),
      body: Form(
        key: formKey,
        child: ListView(
          padding: EdgeInsets.symmetric(horizontal: defaultPadding),
          children: [
            TextFormField(
              controller: nameController,
              decoration: const InputDecoration(hintText: 'Client Name'),
              validator: (value) {
                if (value?.isEmpty ?? true) {
                  return 'Please enter a Client name';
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
            DropdownButtonFormField<String>(
              value: selectedStage,
              decoration: const InputDecoration(hintText: 'Current Stage'),
              items: widget.process.stages.map((Stage stage) {
                return DropdownMenuItem(
                  value: stage.name,
                  child: Text(stage.name),
                );
              }).toList(),
              onChanged: (String? newValue) {
                setState(() {
                  selectedStage = newValue;
                });
              },
            ),
            const SizedBox(height: 20),
            TextFormField(
              decoration:
                  const InputDecoration(hintText: 'Department (Optional)'),
              onChanged: (value) {
                selectedDepartment = value;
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
              decoration: const InputDecoration(hintText: 'Client Lead'),
              items: selectedEmployees.map((entry) {
                return DropdownMenuItem(
                  value: entry.id,
                  child: Text(entry.name),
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
                    setState(() {
                      milestones.add(milestoneController.text);
                      milestoneController.clear();
                    });
                  },
                  icon: const Icon(Icons.add),
                ),
              ],
            ),
            const SizedBox(height: 20),
            // List tiles for milestones
            ...milestones.map((milestone) {
              return ListTile(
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
            }),
            const SizedBox(height: 30),
            LoadingButton(
              style: defaultBlueElevatedButtonStyle,
              onPressed: () async {
                if (formKey.currentState!.validate()) {
                  if (selectedLead != null) {
                    selectedEmployees.remove(selectedLead);
                  }
                  Project project = Project(
                    id: widget.project?.id,
                    name: nameController.text,
                    description: descriptionController.text,
                    employees: selectedEmployees,
                    lead: selectedLead,
                    milestones: milestones,
                    department: selectedDepartment,
                    processId: widget.process.id!,
                    currentStage: selectedStage,
                  );

                  String result;
                  if (widget.project == null) {
                    result = await dataController.uploadProject(project);
                    if (result == 'failed') {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Failed to create project'),
                        ),
                      );
                    } else {
                      project.id = result;
                      dataController.addProject(project.id!, project);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Project created successfully'),
                        ),
                      );
                      context.pop();
                    }
                  } else {
                    result = await dataController.updateProject(project);
                    resultProcessor(
                      result: result,
                      context: context,
                      successMessage: 'Project updated successfully',
                    );
                    context.pop();
                  }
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
}
