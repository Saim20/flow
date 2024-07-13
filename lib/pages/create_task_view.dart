import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:third_eye/controllers/data_controller.dart';
import 'package:third_eye/helpers/styles.dart';
import 'package:third_eye/models/member.dart';
import 'package:third_eye/models/project.dart';
import 'package:third_eye/models/task.dart';
import 'package:third_eye/widgets/loading_button.dart';

class CreateTaskView extends StatefulWidget {
  const CreateTaskView({
    super.key,
    this.project,
    this.task,
  });

  static const routeName = '/create_task';

  final Project? project;
  final Task? task;

  @override
  State<CreateTaskView> createState() => _CreateTaskViewState();
}

class _CreateTaskViewState extends State<CreateTaskView> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  String? selectedMilestone;
  Priority selectedPriority = Priority.medium;
  DateTime selectedDeadline = DateTime.now().add(const Duration(days: 7));
  DateTime? selectedStart;
  List<Member> selectedAssignees = [];

  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  void initState() {
    selectedMilestone = widget.project?.milestones.first;
    super.initState();

    if (widget.task != null) {
      nameController.text = widget.task!.name;
      descriptionController.text = widget.task!.description;
      selectedMilestone = widget.task!.milestone;
      selectedPriority = widget.task!.priority;
      selectedDeadline = widget.task!.deadline;
      selectedStart = widget.task!.start;
      selectedAssignees = widget.task!.assignees;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create Task')),
      body: Form(
        key: formKey,
        child: ListView(
          padding: EdgeInsets.symmetric(horizontal: defaultPadding30),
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
              validator: (value) {
                if (value?.isEmpty ?? true) {
                  return 'Please enter a description';
                }
                return null;
              },
            ),
            const SizedBox(height: 20),
            if (widget.project != null)
              const Padding(
                padding: EdgeInsets.all(8.0),
                child: Text('Milestone', style: TextStyle(fontSize: 16)),
              ),
            if (widget.project != null)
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
            const SizedBox(height: 20),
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
              subtitle:
                  Text(selectedStart?.toString().split(' ')[0] ?? 'Not set'),
              trailing: const Icon(Icons.calendar_today),
              onTap: () async {
                final DateTime? picked = await showDatePicker(
                  context: context,
                  initialDate: selectedStart ?? DateTime.now(),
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
              text: "Select Assignees",
            ),
            const SizedBox(height: 30),
            LoadingButton(
              style: defaultBlueElevatedButtonStyle,
              onPressed: () async {
                if (formKey.currentState!.validate()) {
                  Task task = Task(
                    name: nameController.text,
                    description: descriptionController.text,
                    assignees: selectedAssignees,
                    deadline: selectedDeadline,
                    milestone: selectedMilestone,
                    projectId: widget.project!.id,
                    priority: selectedPriority,
                    start: selectedStart,
                  );

                  String result = await dataController.uploadTask(task);
                  if (result == 'failed') {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Failed to create task')),
                    );
                  } else {
                    task.id = result;
                    dataController.tasks[result] = task;
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                          content: Text('Task created successfully')),
                    );
                    context.pop();
                  }
                }
              },
              child: const Text('Save Task'),
            ),
          ],
        ),
      ),
    );
  }
}

// Reuse the MultiSelectChip widget from the CreateProjectView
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
    List<Widget> choices = [];

    for (var item in widget.memberList) {
      choices.add(Container(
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

    return choices;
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
