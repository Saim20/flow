import 'package:flow/widgets/process_details.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flow/services/data.dart';
import 'package:flow/services/data_controller.dart';
import 'package:flow/helpers/styles.dart';
import 'package:flow/models/process.dart';
import 'package:flow/pages/create_process_view.dart';
import 'package:flow/widgets/project_details.dart';
import 'package:flow/widgets/stage_card.dart';

class Scheduler extends StatelessWidget {
  const Scheduler({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
        listenable: dataController,
        builder: (context, child) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ...dataController.processes.values.map(
                (process) {
                  return ProcessDetails(
                    process: process,
                  );
                },
              ),
              const Divider(
                height: 15,
                thickness: 4,
              ),
              const SizedBox(height: 10),
              ...dataController.projects.values.map((project) {
                return ProjectDetails(
                  project: project,
                );
              }),
            ],
          );
        });
  }
}

class ProjectFilterAlert extends StatefulWidget {
  const ProjectFilterAlert({
    super.key,
    required this.process,
  });

  final Process process;

  @override
  State<ProjectFilterAlert> createState() => _ProjectFilterAlertState();
}

class _ProjectFilterAlertState extends State<ProjectFilterAlert> {
  String? selectedProjectMilestone;
  String? selectedDepartment;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Sort & Filter Tasks'),
      content: const Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          //     DropdownButton<String>(
          //       value: selectedProjectMilestone,
          //       onChanged: (String? newValue) {
          //         setState(() {
          //           selectedProjectMilestone = newValue;
          //         });
          //       },
          //       items: widget.process.milestones
          //           .map((milestone) {
          //             return DropdownMenuItem<String>(
          //               value: milestone,
          //               child: Text(milestone),
          //             );
          //           })
          //           .toList(),
          //     ),
          //     // Example dropdown for department
          //     DropdownButton<String>(
          //       value: selectedDepartment,
          //       onChanged: (String? newValue) {
          //         setState(() {
          //           selectedDepartment = newValue;
          //         });
          //       },
          //       items: widget.process.departments
          //           .map((department) {
          //             return DropdownMenuItem<String>(
          //               value: department,
          //               child: Text(department),
          //             );
          //           })
          //           .toList(),
          //     ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () {
            //TODO Apply sorting and filtering logic here
            Navigator.of(context).pop();
          },
          child: const Text('Apply'),
        ),
      ],
    );
  }
}
