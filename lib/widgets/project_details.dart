import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:third_eye/controllers/data_controller.dart';
import 'package:third_eye/helpers/styles.dart';
import 'package:third_eye/models/process.dart';
import 'package:third_eye/models/project.dart';
import 'package:third_eye/pages/create_client_view.dart';
import 'package:third_eye/pages/create_project_view.dart';
import 'package:third_eye/pages/create_task_view.dart';
import 'package:third_eye/widgets/task_card.dart';

class ProjectDetails extends StatelessWidget {
  const ProjectDetails({
    super.key,
    required this.project,
    this.isClient = false,
    this.process,
  });

  final Project project;
  final bool isClient;
  final Process? process;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
        listenable: dataController,
        builder: (context, child) {
          Project project = dataController.projects[this.project.id]!;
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
                            '${isClient ? 'Client' : 'Project'}: ${project.name}',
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
                              isClient
                                  ? context.push(CreateClientView.routeName,
                                      extra: {
                                          'project': project,
                                          'process': process
                                        })
                                  : context.push(CreateProjectView.routeName,
                                      extra: {'project': project});
                            },
                            icon: const Icon(Icons.edit),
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
                                    extra: {'project': project, 'task': null});
                              },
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
                          padding: const EdgeInsets.only(
                              right: 8, top: 8, bottom: 8),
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
                          padding: const EdgeInsets.only(
                              right: 8, top: 8, bottom: 8),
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
                    children:
                        // sampleTasks.map((task) => TaskCard(task: task)).toList(),
                        (project.tasks.length < 4
                                ? project.tasks
                                : project.tasks.sublist(0, 4))
                            .map((task) => TaskCard(task: task))
                            .toList(),
                  ),
                )
              ],
            ),
          );
        });
  }
}
