import 'package:flow/models/process.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flow/services/auth_controller.dart';
import 'package:flow/services/data_controller.dart';
import 'package:flow/helpers/result_processor.dart';
import 'package:flow/helpers/styles.dart';
import 'package:flow/models/member.dart';
import 'package:flow/models/project.dart';
import 'package:flow/models/task.dart';
import 'package:flow/widgets/loading_button.dart';
import 'package:flow/widgets/multi_select_chip.dart';

class CreateTaskView extends StatefulWidget {
  const CreateTaskView({
    super.key,
    this.project,
    this.task,
    this.department,
    this.process,
    this.currentStage,
  });

  static const routeName = '/create_task';

  final Project? project;
  final Process? process;
  final String? currentStage;
  final String? department;
  final Task? task;

  @override
  State<CreateTaskView> createState() => _CreateTaskViewState();
}

class _CreateTaskViewState extends State<CreateTaskView> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  String? selectedMilestone;
  Priority selectedPriority = Priority.medium;
  String? selectedDepartment;
  DateTime selectedDeadline = DateTime.now().add(const Duration(days: 7));
  DateTime selectedStart = DateTime.now();
  List<Member> selectedAssignees = [];

  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    if (widget.project != null) {
      if (widget.project!.milestones.isNotEmpty) {
        selectedMilestone = widget.project!.milestones.first;
      }
    } else if (widget.task != null) {
      nameController.text = widget.task!.name;
      descriptionController.text = widget.task!.description;
      selectedMilestone = widget.task!.milestone;
      selectedPriority = widget.task!.priority;
      selectedDeadline = widget.task!.deadline;
      selectedStart = widget.task!.start;
      selectedAssignees = widget.task!.assignees;
      selectedDepartment = widget.task!.department;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.task == null ? 'Create Task' : 'Update Task'),
      ),
      body: Form(
        key: formKey,
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: defaultPadding),
          children: [
            TextFormField(
              controller: nameController,
              decoration: const InputDecoration(hintText: 'Task Name'),
              validator: (value) {
                if (value?.isEmpty ?? true) {
                  return 'Please enter a task name';
                }
                return null;
              },
            ),
            const SizedBox(height: 20),
            TextFormField(
              controller: descriptionController,
              decoration: const InputDecoration(hintText: 'Description'),
              maxLines: 3,
            ),
            if (widget.project != null && widget.project!.milestones.isNotEmpty)
              const Padding(
                padding: EdgeInsets.fromLTRB(8, 20, 8, 8),
                child: Text('Milestone', style: TextStyle(fontSize: 16)),
              ),
            if (widget.project != null && widget.project!.milestones.isNotEmpty)
              DropdownButtonFormField<String>(
                value: selectedMilestone,
                decoration: const InputDecoration(hintText: 'Milestone'),
                items: widget.project!.milestones.map((milestone) {
                  return DropdownMenuItem(
                    value: milestone,
                    child: Text(milestone),
                  );
                }).toList(),
                onChanged: (newValue) {
                  setState(() {
                    selectedMilestone = newValue;
                  });
                },
              ),
            //add departments
            if (widget.project == null &&
                widget.task == null &&
                widget.process == null)
              const Padding(
                padding: EdgeInsets.fromLTRB(8, 8, 8, 8),
                child: Text('Department', style: TextStyle(fontSize: 16)),
              ),
            if (widget.project == null &&
                widget.task == null &&
                widget.process == null)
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
            const Padding(
              padding: EdgeInsets.all(8.0),
              child: Text('Priority', style: TextStyle(fontSize: 16)),
            ),
            DropdownButtonFormField<Priority>(
              value: selectedPriority,
              decoration: const InputDecoration(hintText: 'Priority'),
              items: Priority.values.map((priority) {
                return DropdownMenuItem(
                  value: priority,
                  child: Text(priority.toString().split('.').last),
                );
              }).toList(),
              onChanged: (Priority? newValue) {
                if (newValue != null) {
                  setState(() {
                    selectedPriority = newValue;
                  });
                }
              },
            ),
            const SizedBox(height: 20),
            ListTile(
              title: const Text('Deadline'),
              subtitle: Text(selectedDeadline.toString().split(' ')[0]),
              trailing: const Icon(Icons.calendar_today),
              onTap: () async {
                final DateTime? picked = await showDatePicker(
                  context: context,
                  initialDate: selectedDeadline,
                  firstDate: DateTime.now(),
                  lastDate: DateTime.now().add(const Duration(days: 365)),
                );
                if (picked != null && picked != selectedDeadline) {
                  setState(() {
                    selectedDeadline = picked;
                  });
                }
              },
            ),
            const SizedBox(height: 20),
            ListTile(
              title: const Text('Start Date (Optional)'),
              subtitle: Text(selectedStart.toString().split(' ')[0]),
              trailing: const Icon(Icons.calendar_today),
              onTap: () async {
                final DateTime? picked = await showDatePicker(
                  context: context,
                  initialDate: selectedStart,
                  firstDate: DateTime.now(),
                  lastDate: selectedDeadline,
                );
                if (picked != null) {
                  setState(() {
                    selectedStart = picked;
                  });
                }
              },
            ),
            const SizedBox(height: 20),
            MultiSelectChip(
              dataController.members.values.toList(),
              onSelectionChanged: (selectedList) {
                selectedAssignees = selectedList;
              },
              selectedChoices: selectedAssignees,
              text: "Select Assignees",
            ),
            const SizedBox(height: 10),
            // ! Error text for no employees selected
            if (selectedAssignees.isEmpty)
              Padding(
                padding: const EdgeInsets.fromLTRB(8, 8, 8, 8),
                child: Text(
                  'Please select at least one employee',
                  style: TextStyle(fontSize: 12, color: Colors.red[800]),
                ),
              ),
            const SizedBox(height: 30),
            LoadingButton(
              style: defaultBlueElevatedButtonStyle,
              onPressed: () async {
                if (formKey.currentState!.validate() &&
                    selectedAssignees.isNotEmpty) {
                  Task task = Task(
                    id: widget.task?.id,
                    name: nameController.text.trim(),
                    description: descriptionController.text.trim(),
                    assignees: selectedAssignees,
                    deadline: selectedDeadline,
                    milestone: selectedMilestone,
                    projectId: widget.project == null
                        ? widget.task?.projectId
                        : widget.project!.id,
                    priority: selectedPriority,
                    start: selectedStart,
                    department: selectedDepartment,
                    uid: authController.user!.uid,
                    reposted: widget.task == null ? 0 : widget.task!.reposted,
                    processId: widget.process == null
                        ? widget.task?.processId
                        : widget.process!.id,
                    currentStage:
                        widget.currentStage ?? widget.task?.currentStage,
                  );

                  String result;
                  if (widget.task == null) {
                    result = await dataController.uploadTask(task);
                    if (result == 'failed') {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Failed to create task')),
                      );
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                            content: Text('Task created successfully')),
                      );
                      context.pop();
                    }
                  } else {
                    result = await dataController.updateTask(task);
                    resultProcessor(
                      result: result,
                      successMessage: 'Successfully updated Task',
                      context: context,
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
