import 'dart:developer';

import 'package:flow/constants/static_data.dart';
import 'package:flow/constants/theme.dart';
import 'package:flow/helpers/date_time_helpers.dart';
import 'package:flow/helpers/responsiveness.dart';
import 'package:flow/models/milestone.dart';
import 'package:flow/services/projects_controller.dart';
import 'package:flow/widgets/input_header.dart';
import 'package:flow/widgets/section_header.dart';
import 'package:flow/widgets/text_field_button.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flow/services/auth/auth_controller.dart';
import 'package:flow/services/data/data_controller.dart';
import 'package:flow/helpers/result_processor.dart';
import 'package:flow/helpers/styles.dart';
import 'package:flow/models/employee.dart';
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
  String? selectedProcess;
  String? selectedStage;
  List<String> selectedDepartments = [];
  late List<String> allDepartments;
  String? selectedDepartment;
  Employee? selectedLead;
  List<Milestone> milestones = [];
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
            InputHeader(title: 'Project Name'),
            const SizedBox(height: 10),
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
            InputHeader(title: 'Project Description'),
            const SizedBox(height: 10),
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
            InputHeader(title: 'Departments'),
            const SizedBox(height: 10),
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
            InputHeader(title: 'Project Lead'),
            const SizedBox(height: 10),

            SearchAnchor(
              builder: (BuildContext context, SearchController controller) {
                return SearchBar(
                  hintText: 'Search lead',
                  controller: controller,
                  padding: const MaterialStatePropertyAll<EdgeInsets>(
                      EdgeInsets.symmetric(horizontal: 16.0)),
                  onTap: () {
                    controller.openView();
                  },
                  onChanged: (_) {
                    controller.openView();
                  },
                  leading: const Icon(Icons.search),
                  trailing: const <Widget>[],
                );
              },
              suggestionsBuilder:
                  (BuildContext context, SearchController controller) {
                return dataController.employees.values.where((member) {
                  return (member.name.toLowerCase().contains(
                            controller.text.toLowerCase(),
                          )) ||
                      (member.email.toLowerCase().contains(
                            controller.text.toLowerCase(),
                          ));
                }).map((member) => ListTile(
                      title: Text(member.name),
                      subtitle: Text(member.email),
                      onTap: () {
                        selectedLead = member;
                        controller.closeView(member.name);
                        setState(() {});
                      },
                    ));
              },
            ),
            const SizedBox(height: 10),
            // ! Error text for no employees selected
            if (selectedLead == null)
              Padding(
                padding: const EdgeInsets.fromLTRB(8, 8, 8, 8),
                child: Text(
                  'Please select project lead',
                  style: TextStyle(fontSize: 12, color: Colors.red[800]),
                ),
              ),
            if (selectedLead != null)
              ListTile(
                title: Text(selectedLead!.name),
                subtitle: Text(selectedLead!.email),
                leading: Icon(Icons.person),
                trailing: IconButton(
                  onPressed: () {
                    setState(() {
                      selectedLead = null;
                    });
                  },
                  icon: const Icon(Icons.delete),
                ),
              ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              style: defaultBlueElevatedButtonStyle,
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) {
                    return Dialog(
                      elevation: 10,
                      child: MilestoneUpdater(
                        onCompletion: (milestone, index) {
                          setState(() {
                            milestones.add(milestone);
                          });
                          Navigator.pop(context);
                        },
                      ),
                    );
                  },
                );
              },
              label: Text('Add Milestone'),
              icon: const Icon(Icons.add),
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
                  Milestone temp = milestones[newIndex];
                  milestones[newIndex] = milestones[oldIndex];
                  milestones[oldIndex] = temp;
                });
              },
              shrinkWrap: true,
              children: milestones.map((milestone) {
                return MilestoneTile(
                  key: ValueKey(milestone),
                  index: milestones.indexOf(milestone),
                  milestone: milestone,
                  onDelete: (value) {
                    setState(() {
                      milestones
                          .removeWhere((element) => element.name == value);
                    });
                  },
                  onUpdate: (milestone, index) {
                    setState(() {
                      milestones[index] = milestone;
                    });
                  },
                );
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
    if (formKey.currentState!.validate() && selectedLead != null) {
      Project project = Project(
        id: widget.project?.id,
        name: nameController.text.trim(),
        description: descriptionController.text.trim(),
        lead: selectedLead,
        departments: selectedDepartments,
        uid: authController.user!.uid,
      );

      String result;
      if (widget.project == null) {
        result = await projectsController.uploadProject(project);
        if (result == 'failed') {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Failed to create project')),
          );
        } else {
          for (var milestone in milestones) {
            milestone.projectId = result;
            await projectsController.uploadMilestone(milestone);
          }
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Project created successfully')),
          );
          context.pop();
        }
      } else {
        result = await projectsController.updateProject(project);
        if (result == 'failed') {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Failed to update project')),
          );
        } else {
          for (var milestone in milestones) {
            if (milestone.projectId.isEmpty) {
              milestone.projectId = project.id!;
            }
            await projectsController.updateMilestone(milestone);
          }
        }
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

class MilestoneTile extends StatefulWidget {
  const MilestoneTile({
    super.key,
    required this.milestone,
    required this.onDelete,
    required this.onUpdate,
    required this.index,
  });

  final Milestone milestone;
  final Function(String milestone) onDelete;
  final Function(Milestone milestone, int index) onUpdate;
  final int index;

  @override
  State<MilestoneTile> createState() => _MilestoneTileState();
}

class _MilestoneTileState extends State<MilestoneTile> {
  @override
  Widget build(BuildContext context) {
    return ListTile(
      key: ValueKey(widget.milestone),
      title: Text(widget.milestone.name),
      subtitle: Text(
        '${dateTimeToDDMMMMYYYY(widget.milestone.startDate)} - ${dateTimeToDDMMMMYYYY(widget.milestone.endDate)}',
      ),
      tileColor: blue2,
      leading: IconButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) {
              return Dialog(
                elevation: 10,
                child: MilestoneUpdater(
                  milestone: widget.milestone,
                  index: null,
                  onCompletion: (milestone, index) {
                    widget.onUpdate(milestone, widget.index);
                    Navigator.pop(context);
                  },
                ),
              );
            },
          );
        },
        icon: const Icon(Icons.edit),
      ),
      trailing: IconButton(
        onPressed: () {
          widget.onDelete(widget.milestone.name);
        },
        icon: const Icon(Icons.delete),
      ),
    );
  }
}

class MilestoneUpdater extends StatefulWidget {
  const MilestoneUpdater({
    super.key,
    required this.onCompletion,
    this.milestone,
    this.index,
  });

  final Function(Milestone milestone, int? index) onCompletion;
  final Milestone? milestone;
  final int? index;

  @override
  State<MilestoneUpdater> createState() => _MilestoneUpdaterState();
}

class _MilestoneUpdaterState extends State<MilestoneUpdater> {
  final formKey = GlobalKey<FormState>();
  // Controllers
  final nameController = TextEditingController();
  final descriptionController = TextEditingController();
  List<Employee> selectedEmployees = [];
  late String status;
  DateTime startDate = DateTime.now();
  DateTime endDate = DateTime.now();

  @override
  void initState() {
    if (widget.milestone != null) {
      nameController.text = widget.milestone!.name;
      descriptionController.text = widget.milestone!.description;
      startDate = widget.milestone!.startDate;
      endDate = widget.milestone!.endDate;
      status = widget.milestone!.status;
      selectedEmployees = widget.milestone!.employees;
    } else {
      status = milestoneStatuses[0];
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: isWideScreen(context) ? 200 : 20.0,
        vertical: isWideScreen(context) ? 100 : 20.0,
      ),
      child: Form(
        key: formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            SectionHeader(title: 'Add Milestone'),
            const SizedBox(height: 10),
            TextFormField(
              controller: nameController,
              decoration: InputDecoration(
                labelText: 'Name',
              ),
              validator: (value) {
                if (value?.isEmpty ?? true) {
                  return 'Please enter a name';
                }
                return null;
              },
            ),
            const SizedBox(height: 10),
            TextFormField(
              controller: descriptionController,
              decoration: InputDecoration(
                labelText: 'Description',
              ),
              maxLines: 3,
              validator: (value) {
                if (value?.isEmpty ?? true) {
                  return 'Please enter a description';
                }
                return null;
              },
            ),
            const SizedBox(height: 10),
            SearchAnchor(
              builder: (BuildContext context, SearchController controller) {
                return SearchBar(
                  hintText: 'Search employees',
                  controller: controller,
                  padding: const MaterialStatePropertyAll<EdgeInsets>(
                      EdgeInsets.symmetric(horizontal: 16.0)),
                  onTap: () {
                    controller.openView();
                  },
                  onChanged: (_) {
                    controller.openView();
                  },
                  leading: const Icon(Icons.search),
                  trailing: const <Widget>[],
                );
              },
              suggestionsBuilder:
                  (BuildContext context, SearchController controller) {
                return dataController.employees.values.where((member) {
                  return (member.name.toLowerCase().contains(
                                controller.text.toLowerCase(),
                              ) ||
                          member.email.toLowerCase().contains(
                                controller.text.toLowerCase(),
                              )) &&
                      selectedEmployees.where((e) => e.id == member.id).isEmpty;
                }).map((member) => ListTile(
                      title: Text(member.name),
                      subtitle: Text(member.email),
                      onTap: () {
                        selectedEmployees.add(member);
                        controller.closeView('');
                        controller.openView();
                        setState(() {});
                      },
                    ));
              },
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
            if (selectedEmployees.isNotEmpty)
              MultiSelectChip(
                selectedEmployees,
                onSelectionChanged: (selectedList) {
                  setState(() {
                    selectedEmployees = selectedList;
                  });
                },
                selectedChoices: selectedEmployees,
                text: "Select Employees",
              ),
            const SizedBox(height: 10),
            Row(
              children: [
                TextButton.icon(
                  icon: Icon(Icons.calendar_today),
                  onPressed: () async {
                    final date = await showDatePicker(
                      context: context,
                      initialDate: DateTime.now(),
                      firstDate: DateTime(1900),
                      lastDate: DateTime.now(),
                    );
                    if (date != null) {
                      setState(() {
                        startDate = date;
                      });
                    }
                  },
                  label: Text(
                    'Start: ${dateTimeToDDMMMMYYYY(startDate)}',
                  ),
                ),
                SizedBox(width: 10),
                TextButton.icon(
                  icon: Icon(Icons.calendar_today),
                  onPressed: () async {
                    final date = await showDatePicker(
                      context: context,
                      initialDate: DateTime.now(),
                      firstDate: DateTime(1900),
                      lastDate: DateTime.now().add(Duration(days: 365)),
                    );
                    if (date != null) {
                      setState(() {
                        endDate = date;
                      });
                    }
                  },
                  label: Text(
                    'End: ${dateTimeToDDMMMMYYYY(endDate)}',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            DropdownButtonFormField<String>(
              value: status,
              decoration: const InputDecoration(
                labelText: 'Status',
              ),
              items: milestoneStatuses.map((status) {
                return DropdownMenuItem(
                  value: status,
                  child: Text(status),
                );
              }).toList(),
              onChanged: (String? newValue) {
                setState(() {
                  status = newValue!;
                });
              },
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Text('Cancel'),
                ),
                const SizedBox(width: 10),
                LoadingButton(
                  onPressed: () async {
                    if (formKey.currentState!.validate() &&
                        selectedEmployees.isNotEmpty) {
                      // Add education
                      final milestone = Milestone(
                        name: nameController.text.trim(),
                        description: descriptionController.text.trim(),
                        status: status,
                        startDate: startDate,
                        endDate: endDate,
                        employees: selectedEmployees,
                        projectId: widget.milestone != null
                            ? widget.milestone!.projectId
                            : '',
                      );
                      widget.onCompletion(milestone, widget.index);
                    }
                  },
                  child: Text('Save'),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
