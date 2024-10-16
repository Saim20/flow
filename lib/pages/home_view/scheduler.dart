import 'package:flow/helpers/responsiveness.dart';
import 'package:flow/helpers/styles.dart';
import 'package:flow/models/project.dart';
import 'package:flow/services/processes_controller.dart';
import 'package:flow/services/projects_controller.dart';
import 'package:flow/widgets/process_details.dart';
import 'package:flow/widgets/section_header.dart';
import 'package:flutter/material.dart';
import 'package:flow/models/process.dart';
import 'package:flow/widgets/project_details.dart';

class Scheduler extends StatefulWidget {
  const Scheduler({super.key});

  @override
  State<Scheduler> createState() => _SchedulerState();
}

class _SchedulerState extends State<Scheduler> {
  String? selectedProcess;
  String? selectedProject;

  TextEditingController projectController = TextEditingController();
  TextEditingController processController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListenableBuilder(
          listenable: processesController,
          builder: (context, child) {
            if (selectedProcess == null) {
              if (processesController.processes.isNotEmpty) {
                selectedProcess = processesController.processes.values.first.id;
              } else {
                return const Center(child: Text('No processes available'));
              }
            }
            Process process = processesController.processes[selectedProcess]!;
            processController.text = process.name;
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: Row(
                    children: [
                      SectionHeader(title: 'Process: '),
                      const SizedBox(width: 10),
                      Expanded(
                        child: DropdownMenu<String>(
                          width: screenWidth(context),
                          dropdownMenuEntries: [
                            for (var process
                                in processesController.processes.values)
                              DropdownMenuEntry<String>(
                                value: process.id!,
                                label: process.name,
                              )
                          ],
                          label: Text('Selected Process'),
                          controller: processController,
                          onSelected: (value) {
                            setState(() {
                              selectedProcess = value!;
                            });
                          },
                        ),
                      ),
                      const SizedBox(width: 10),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                ProcessDetails(process: process),
              ],
            );
          },
        ),
        const SizedBox(height: 30),
        ListenableBuilder(
          listenable: projectsController,
          builder: (context, child) {
            if (selectedProject == null) {
              if (projectsController.projects.isNotEmpty) {
                selectedProject = projectsController.projects.values.first.id;
              } else {
                return const Center(child: Text('No projects available'));
              }
            }
            Project project = projectsController.projects[selectedProject]!;
            projectController.text = project.name;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: Row(
                    children: [
                      SectionHeader(title: 'Project: '),
                      const SizedBox(width: 10),
                      Expanded(
                        child: DropdownMenu<String>(
                          width: screenWidth(context),
                          dropdownMenuEntries: [
                            for (var project
                                in projectsController.projects.values)
                              DropdownMenuEntry<String>(
                                value: project.id!,
                                label: project.name,
                              )
                          ],
                          label: Text('Selected Project'),
                          controller: projectController,
                          onSelected: (value) {
                            setState(() {
                              selectedProject = value!;
                            });
                          },
                        ),
                      ),
                      const SizedBox(width: 10),
                      ElevatedButton(
                        onPressed: () {},
                        child: const Text('Sort & Filter'),
                      ),
                      const SizedBox(width: defaultPadding),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                ProjectDetails(project: project),
              ],
            );
          },
        ),
      ],
    );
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
