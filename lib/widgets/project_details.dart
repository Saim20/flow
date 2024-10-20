import 'package:flow/constants/theme.dart';
import 'package:flow/pages/project_details_view.dart';
import 'package:flow/services/projects_controller.dart';
import 'package:flow/services/tasks_controller.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flow/helpers/styles.dart';
import 'package:flow/models/project.dart';
import 'package:flow/models/task.dart';
import 'package:flow/pages/all_tasks_view.dart';
import 'package:flow/pages/create_project_view.dart';
import 'package:flow/pages/create_task_view.dart';
import 'package:flow/widgets/task_card.dart';

class ProjectDetails extends StatelessWidget {
  const ProjectDetails({
    super.key,
    required this.project,
  });

  final Project project;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: defaultPadding),
            child: Column(
              children: [
                Row(
                  children: [
                    InkWell(
                      onTap: () {
                        context.push(ProjectDetailsView.routeName,extra: project);
                      },
                      child: Text(
                        'Project: ${project.name}',
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                          color: blue5,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    IconButton.filled(
                      color: Colors.white,
                      onPressed: () {
                        context.push(CreateProjectView.routeName,
                            extra: {'project': project});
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
                                title: const Text('Delete Project'),
                                content: const Text(
                                    'This will delete the project and all of its tasks. Are you sure?'),
                                actions: [
                                  TextButton(
                                    onPressed: () {
                                      // Pop the dialog
                                      Navigator.of(context).pop();
                                    },
                                    child: const Text('Cancel'),
                                  ),
                                  TextButton(
                                    onPressed: () {
                                      projectsController.deleteProject(project);
                                      // Pop the dialog
                                      Navigator.of(context).pop();
                                    },
                                    child: const Text('Delete'),
                                  ),
                                ],
                              );
                            });
                      },
                      icon: const Icon(Icons.delete),
                    )
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: Row(
                    children: [
                      ElevatedButton.icon(
                        onPressed: () {
                          context.push(CreateTaskView.routeName,
                              extra: {'project': project});
                        },
                        style: ButtonStyle(
                          backgroundColor: WidgetStatePropertyAll(
                            Theme.of(context).colorScheme.tertiary,
                          ),
                          foregroundColor: WidgetStatePropertyAll(
                            Theme.of(context).colorScheme.onTertiary,
                          ),
                        ),
                        icon: const Icon(
                          Icons.add,
                          color: Colors.white,
                        ),
                        label: const Text('Add Task'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 50,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                const SizedBox(
                  width: defaultPadding,
                ),
                Padding(
                  padding: const EdgeInsets.only(right: 8, top: 8, bottom: 8),
                  child: Chip(
                    label: Text(project.lead.name),
                    color: WidgetStatePropertyAll(
                        Theme.of(context).colorScheme.primary),
                    labelStyle: TextStyle(
                        color: Theme.of(context).colorScheme.onPrimary),
                  ),
                ),
                const SizedBox(
                  width: 20,
                ),
              ],
            ),
          ),
          SizedBox(
            height: 275,
            child: ListView(
              shrinkWrap: true,
              scrollDirection: Axis.horizontal,
              children: [
                const SizedBox(
                  width: defaultPadding,
                ),
                ...project.milestones.map((milestone) {
                  return SizedBox(
                    width: 430,
                    height: 270,
                    child: Card(
                      color: Theme.of(context).colorScheme.secondary,
                      child: ListenableBuilder(
                          listenable: tasksController,
                          builder: (context, child) {
                            List<Task> tasksInMilestone = milestone.tasks;
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding:
                                      const EdgeInsets.fromLTRB(20, 15, 17, 8),
                                  child: Text(
                                    milestone.name,
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 20,
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onSecondary,
                                    ),
                                  ),
                                ),
                                ...(tasksInMilestone.length > 2
                                        ? tasksInMilestone.sublist(0, 2)
                                        : tasksInMilestone)
                                    .map(
                                  (task) => Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 5),
                                    child: TaskCard(task: task),
                                  ),
                                ),
                                if (tasksInMilestone.length > 2)
                                  Expanded(
                                    child: Center(
                                      child: TextButton(
                                        onPressed: () {
                                          context.push(
                                            AllTasksView.routeName,
                                            extra: project,
                                          );
                                        },
                                        style: ButtonStyle(
                                          foregroundColor:
                                              WidgetStatePropertyAll(
                                            Theme.of(context)
                                                .colorScheme
                                                .onSecondary,
                                          ),
                                        ),
                                        child: const Text('View All'),
                                      ),
                                    ),
                                  ),
                              ],
                            );
                          }),
                    ),
                  );
                }),
                const SizedBox(
                  width: defaultPadding,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
