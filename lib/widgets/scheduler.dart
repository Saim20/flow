import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:third_eye/controllers/data.dart';
import 'package:third_eye/controllers/data_controller.dart';
import 'package:third_eye/helpers/date_time_helpers.dart';
import 'package:third_eye/models/process.dart';
import 'package:third_eye/models/project.dart';
import 'package:third_eye/models/task.dart';
import 'package:third_eye/pages/create_task_view.dart';
import 'package:third_eye/pages/task_details_view.dart';
import 'package:third_eye/samples.dart';

import '../pages/process_view.dart';

class Scheduler extends StatelessWidget {
  const Scheduler({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: ListenableBuilder(
          listenable: dataController,
          builder: (context, child) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // TODO add a button to add a project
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
                              //TODO if manager
                              const Spacer(),
                              const ProcessButtons(),
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 350,
                          child: ListView(
                            scrollDirection: Axis.horizontal,
                            physics: const BouncingScrollPhysics(),
                            children: [
                              SizedBox(
                                width: sp,
                              ),
                              ...process.stages.map(
                                (stage) => StageCard(
                                  stage: stage,
                                  projects: stage.projects,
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
                // TODO add a button to add a process
                const SizedBox(
                  height: 20,
                ),
                ...(dataController.projects.values.where((project) {
                  return project.processId == null;
                }).toList())
                    .map((project) {
                  return ProjectsDetails(
                    project: project,
                  );
                }),
              ],
            );
          }),
    );
  }
}

class ProcessButtons extends StatelessWidget {
  const ProcessButtons({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.add_circle),
        ),
        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.edit),
        ),
        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.delete),
        ),
      ],
    );
  }
}

class ProjectsDetails extends StatelessWidget {
  const ProjectsDetails({
    super.key,
    required this.project,
  });

  final Project project;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20, left: 30, right: 30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Project: ${project.name}',
                style: const TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
              ),
              ElevatedButton.icon(
                onPressed: () {
                  context.push(CreateTaskView.routeName,
                      extra: {'p': project, 't': null});
                },
                icon: const Icon(Icons.add),
                label: const Text('Add Task'),
              ),
            ],
          ),
          SizedBox(
            height: 50,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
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
              ],
            ),
          ),
          Wrap(
            children: sampleTasks.map((task) => TaskCard(task: task)).toList(),
            // (project.tasks.length < 4
            //         ? project.tasks
            //         : project.tasks.sublist(0, 4))
            //     .map((task) => TaskCard(task: task))
            //     .toList(),
          )
        ],
      ),
    );
  }
}

class TaskCard extends StatelessWidget {
  const TaskCard({
    super.key,
    required this.task,
  });

  final Task task;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        context.go(TaskViewPage.routeName, extra: task);
      },
      child: SizedBox(
        width: 200,
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(10.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      task.name,
                      style: const TextStyle(
                        fontSize: 16,
                      ),
                    ),
                    IconButton(onPressed: () {
                      context.push(CreateTaskView.routeName, extra: {'t': task});
                    }, icon: const Icon(Icons.edit)),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      'Deadline: ${dateTimeToFormattedString(task.deadline)}',
                      style: const TextStyle(
                        fontSize: 13,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class StageCard extends StatelessWidget {
  const StageCard({
    super.key,
    required this.stage,
    required this.projects,
    required this.process
  });

  final Process process;
  final Stage stage;
  final List<Project> projects;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 10, top: 10),
      child: SizedBox(
        height: 320,
        width: 250,
        child: Column(
          children: [
            SizedBox(
              width: 250,
              height: 70,
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.only(left: 20),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        height: 30,
                        width: 30,
                        decoration: BoxDecoration(
                          color: stage.color,
                          borderRadius: BorderRadius.circular(50),
                        ),
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            stage.name,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 19,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(
              height: 5,
            ),
            SizedBox(
              width: 250,
              height: 240,
              child: Card(
                color: Theme.of(context).colorScheme.secondary,
                child: InkWell(
                  onTap: () {
                    context.push(ProcessView.routeName, extra: process);
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ...projects.map(
                          (project) => Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text(
                              ' • ${project.name}',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                                color: Theme.of(context).colorScheme.onSecondary,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
