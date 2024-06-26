import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:third_eye/src/helpers/date_time_helpers.dart';
import 'package:third_eye/src/models/process.dart';
import 'package:third_eye/src/models/task.dart';
import 'package:third_eye/src/pages/setter/task/task_details_view.dart';
import 'package:third_eye/src/samples.dart';

class Scheduler extends StatelessWidget {
  const Scheduler({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ...(sampleProjects).map((project) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Project: ${project.name}',
                    style: const TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Wrap(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(right: 8, top: 8),
                        child: Chip(
                          label: Text(project.lead.name),
                          color: WidgetStatePropertyAll(
                              Theme.of(context).colorScheme.primary),
                          labelStyle: TextStyle(
                              color: Theme.of(context).colorScheme.onPrimary),
                        ),
                      ),
                      ...project.employees.map(
                        (e) => Padding(
                          padding: const EdgeInsets.only(right: 8, top: 8),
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
                  Column(
                    children: (project.tasks.length < 4
                            ? project.tasks
                            : project.tasks.sublist(0, 4))
                        .map((task) => TaskCard(task: task))
                        .toList(),
                  )
                ],
              ),
            );
          }),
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
        child: Expanded(
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    task.name,
                    style: const TextStyle(
                      fontSize: 16,
                    ),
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
      ),
    );
  }
}

class StageCard extends StatelessWidget {
  const StageCard({
    super.key,
    required this.stage,
    required this.tasks,
  });

  final Stage stage;
  final List<Task> tasks;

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
              child: Expanded(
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
            ),
            const SizedBox(
              height: 5,
            ),
            SizedBox(
              width: 250,
              height: 240,
              child: Expanded(
                child: Card(
                  // shape: RoundedRectangleBorder(
                  //   borderRadius: const BorderRadius.all(
                  //     Radius.circular(15),
                  //   ),
                  //   side: BorderSide(
                  //     color: Theme.of(context).colorScheme.primary,
                  //     width: 0.7,
                  //   ),
                  // ),
                  color: Theme.of(context).colorScheme.secondary,
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ...tasks.map(
                          (e) => Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text(
                              ' • ${e.name}',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                                color:
                                    Theme.of(context).colorScheme.onSecondary,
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
