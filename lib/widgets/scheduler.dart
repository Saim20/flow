import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:third_eye/controllers/data.dart';
import 'package:third_eye/controllers/data_controller.dart';
import 'package:third_eye/helpers/styles.dart';
import 'package:third_eye/models/process.dart';
import 'package:third_eye/pages/create_process_view.dart';
import 'package:third_eye/pages/create_project_view.dart';
import 'package:third_eye/widgets/project_details.dart';
import 'package:third_eye/widgets/stage_card.dart';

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
              Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: defaultPadding, vertical: 10),
                child: ElevatedButton.icon(
                  onPressed: () {
                    context.push(CreateProcessView.routeName);
                  },
                  icon: const Icon(Icons.add),
                  label: const Text('Add Process'),
                ),
              ),
              ...dataController.processes.values.map(
                (process) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: sp),
                        child: Row(
                          children: [
                            Text(
                              process.name,
                              style: const TextStyle(
                                fontSize: 25,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(width: 10),
                            IconButton.filled(
                              color: Colors.white,
                              onPressed: () {
                                context.push(CreateProcessView.routeName,
                                    extra: process);
                              },
                              icon: const Icon(Icons.edit),
                            ),
                            const SizedBox(width: 10),
                            IconButton.filled(
                              color: Colors.white,
                              onPressed: () {
                                showDialog(
                                    context: context,
                                    builder: (context) {
                                      return AlertDialog(
                                        title: const Text('Delete Process'),
                                        content: const Text(
                                            'This will delete the process and all of its underlying projects. Are you sure?'),
                                        actions: [
                                          TextButton(
                                            onPressed: () {
                                              Navigator.pop(context);
                                            },
                                            child: const Text('Cancel'),
                                          ),
                                          TextButton(
                                            onPressed: () {
                                              //TODO dataController.deleteProject(project);
                                              print('${process.name}  deleted');
                                              Navigator.pop(context);
                                              context.pop();
                                            },
                                            child: const Text('Delete'),
                                          ),
                                        ],
                                      );
                                    });
                              },
                              icon: const Icon(Icons.delete),
                            ),
                            const Spacer(),
                            ElevatedButton.icon(
                              onPressed: () {
                                showDialog(
                                  context: context,
                                  builder: (BuildContext context) {
                                    return ProjectFilterAlert(
                                      process: process,
                                    );
                                  },
                                );
                              },
                              icon: const Icon(Icons.filter_alt),
                              label: const Text('Filter & Sort'),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 340,
                        child: ListView(
                          scrollDirection: Axis.horizontal,
                          physics: const BouncingScrollPhysics(),
                          children: [
                            SizedBox(
                              width: defaultPadding,
                            ),
                            ...process.stages.map(
                              (stage) => StageCard(
                                stage: stage,
                                process: process,
                              ),
                            )
                          ],
                        ),
                      ),
                    ],
                  );
                },
              ),
              const Divider(
                height: 15,
                thickness: 4,
              ),
              Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: defaultPadding, vertical: 10),
                child: ElevatedButton.icon(
                  onPressed: () {
                    context.push(CreateProjectView.routeName);
                  },
                  icon: const Icon(Icons.add),
                  label: const Text('Add Project'),
                ),
              ),
              ...(dataController.projects.values.where((project) {
                return project.processId == null;
              }).toList())
                  .map((project) {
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
      title: Text('Sort & Filter Tasks'),
      content: Column(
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
          child: Text('Apply'),
        ),
      ],
    );
  }
}
