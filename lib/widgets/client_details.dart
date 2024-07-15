import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:third_eye/controllers/data_controller.dart';
import 'package:third_eye/helpers/styles.dart';
import 'package:third_eye/models/process.dart';
import 'package:third_eye/models/project.dart';
import 'package:third_eye/pages/create_client_view.dart';
import 'package:third_eye/pages/create_task_view.dart';
import 'package:third_eye/widgets/task_card.dart';

class ClientDetails extends StatelessWidget {
  const ClientDetails({
    super.key,
    required this.project,
    this.process,
  });

  final Project project;
  final Process? process;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: defaultPadding),
            child: Column(
              children: [
                Row(
                  children: [
                    Text(
                      project.name,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(width: 10),
                    IconButton.filled(
                      color: Colors.white,
                      onPressed: () {
                        context.push(CreateClientView.routeName,
                            extra: {'project': project, 'process': process});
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
                                      dataController.deleteProject(project);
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
                        icon: const Icon(Icons.add),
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
                SizedBox(
                  width: defaultPadding,
                ),
                if (project.lead != null)
                  Padding(
                    padding: const EdgeInsets.only(right: 8, top: 8, bottom: 8),
                    child: Chip(
                      label: Text(project.lead!.name),
                      color: WidgetStatePropertyAll(
                          Theme.of(context).colorScheme.primary),
                      labelStyle: TextStyle(
                          color: Theme.of(context).colorScheme.onPrimary),
                    ),
                  ),
                ...project.employees.map(
                  (e) => Padding(
                    padding: const EdgeInsets.only(right: 8, top: 8, bottom: 8),
                    child: Chip(
                      label: Text(e.name),
                      color: WidgetStatePropertyAll(
                          Theme.of(context).colorScheme.secondary),
                      labelStyle: TextStyle(
                        color: Theme.of(context).colorScheme.onSecondary,
                      ),
                    ),
                  ),
                ),
                const SizedBox(
                  width: 20,
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: defaultPadding),
            child: Wrap(
              children: project.tasks
                  .map(
                    (task) => TaskCard(
                      task: task,
                    ),
                  )
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }
}
