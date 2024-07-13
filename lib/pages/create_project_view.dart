// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:third_eye/controllers/data_controller.dart';
import 'package:third_eye/helpers/styles.dart';
import 'package:third_eye/models/member.dart';
import 'package:third_eye/models/project.dart';
import 'package:third_eye/models/process.dart';
import 'package:third_eye/widgets/loading_button.dart';

class CreateProjectView extends StatefulWidget {
  const CreateProjectView({super.key});

  static const routeName = '/create_project';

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
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create Project')),
      body: Form(
        key: formKey,
        child: ListView(
          padding: EdgeInsets.symmetric(horizontal: defaultPadding30),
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
            DropdownButtonFormField<String>(
              value: selectedProcess,
              decoration: const InputDecoration(hintText: 'Process'),
              items: [
                const DropdownMenuItem(
                  value: null,
                  child: Text('None'),
                ),
                ...dataController.processes.entries.map((entry) {
                  return DropdownMenuItem(
                    value: entry.key,
                    child: Text(entry.value.name),
                  );
                }),
              ],
              onChanged: (String? newValue) {
                setState(() {
                  selectedProcess = newValue;
                  selectedStage = null; // Reset stage when process changes
                });
              },
              validator: (value) {
                if (value == null) {
                  return 'Please select a process';
                }
                return null;
              },
            ),
            const SizedBox(height: 20),
            DropdownButtonFormField<String>(
              value: selectedStage,
              decoration: const InputDecoration(hintText: 'Current Stage'),
              items: selectedProcess != null
                  ? dataController.processes[selectedProcess]?.stages
                      .map((Stage stage) {
                      return DropdownMenuItem(
                        value: stage.name,
                        child: Text(stage.name),
                      );
                    }).toList()
                  : [],
              onChanged: (String? newValue) {
                setState(() {
                  selectedStage = newValue;
                });
              },
              validator: (value) {
                if (value == null) {
                  return 'Please select a stage';
                }
                return null;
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
                });
              },
              text: "Select Employees",
            ),
            const SizedBox(height: 20),
            DropdownButtonFormField<String>(
              value: selectedLead?.id,
              decoration: const InputDecoration(hintText: 'Project Lead'),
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
            }).toList(),
            const SizedBox(height: 30),
            LoadingButton(
              style: defaultBlueElevatedButtonStyle,
              onPressed: () async {
                if (formKey.currentState!.validate()) {
                  Project project = Project(
                    name: nameController.text,
                    description: descriptionController.text,
                    employees: selectedEmployees,
                    lead: selectedLead,
                    milestones: milestones,
                    department: selectedDepartment,
                    processId: selectedProcess,
                    currentStage: selectedStage,
                  );

                  String result = await dataController.uploadProject(project);
                  if (result == 'failed') {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Failed to create project')),
                    );
                  } else {
                    project.id = result;
                    dataController.projects[result] = project;
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                          content: Text('Project created successfully')),
                    );
                    context.pop();
                  }
                }
              },
              child: const Text('Create Project'),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

class MultiSelectChip extends StatefulWidget {
  final List<Member> memberList;
  final Function(List<Member>) onSelectionChanged;
  final String text;

  const MultiSelectChip(this.memberList,
      {super.key, required this.onSelectionChanged, required this.text});

  @override
  _MultiSelectChipState createState() => _MultiSelectChipState();
}

class _MultiSelectChipState extends State<MultiSelectChip> {
  List<Member> selectedChoices = [];

  _buildChoiceList() {
    List<Widget> choicesNotTicked = [];
    List<Widget> choicesTicked = [];

    for (var item in widget.memberList) {
      if (selectedChoices.contains(item)) {
        choicesTicked.add(Container(
          padding: const EdgeInsets.all(2.0),
          child: ChoiceChip(
            label: Text(item.name),
            selected: selectedChoices.contains(item),
            onSelected: (selected) {
              setState(() {
                selectedChoices.contains(item)
                    ? selectedChoices.remove(item)
                    : selectedChoices.add(item);
                widget.onSelectionChanged(selectedChoices);
              });
            },
          ),
        ));
      } else {
        choicesNotTicked.add(Container(
          padding: const EdgeInsets.all(2.0),
          child: ChoiceChip(
            label: Text(item.name),
            selected: selectedChoices.contains(item),
            onSelected: (selected) {
              setState(() {
                selectedChoices.contains(item)
                    ? selectedChoices.remove(item)
                    : selectedChoices.add(item);
                widget.onSelectionChanged(selectedChoices);
              });
            },
          ),
        ));
      }
    }

    return [...choicesTicked, ...choicesNotTicked];
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(widget.text,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        Wrap(
          children: _buildChoiceList(),
        ),
      ],
    );
  }
}
