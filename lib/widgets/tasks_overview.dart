import 'package:flow/helpers/responsiveness.dart';
import 'package:flow/helpers/styles.dart';
import 'package:flow/models/task.dart';
import 'package:flow/services/data_controller.dart';
import 'package:flutter/material.dart';

class TasksOverview extends StatefulWidget {
  const TasksOverview({super.key});

  @override
  State<TasksOverview> createState() => _TasksOverviewState();
}

class _TasksOverviewState extends State<TasksOverview> {
  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
        listenable: dataController,
        builder: (context, child) {
          var children = [
            TaskColumn(
              title: 'Tasks Not Started',
              color: Colors.grey,
              tasks: dataController.getAllOngoingTasks(),
            ),
            TaskColumn(
              title: 'Ongoing Tasks',
              color: Colors.blue,
              tasks: dataController.getAllOngoingTasks(),
            ),
            TaskColumn(
              title: 'Completed Tasks',
              color: Colors.green,
              tasks: dataController.getAllCompletedTasks(),
            ),
            TaskColumn(
              title: 'Tasks with issues',
              color: Colors.red,
              tasks: dataController.getAllTasksWithIssues(),
            ),
          ];
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: defaultPadding),
            child: isWideScreen(context)
                ? Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: children,
                  )
                : Column(
                    children: children,
                  ),
          );
        });
  }
}

class TaskColumn extends StatelessWidget {
  const TaskColumn({
    super.key,
    required this.title,
    required this.color,
    required this.tasks,
  });

  final String title;
  final Color color;
  final List<Task> tasks;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(10, 10, 10, 10),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(10.0),
              child: Row(
                children: [
                  Container(
                    height: 30,
                    width: 30,
                    decoration: BoxDecoration(
                      color: color,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 5),
                  Text(
                    title,
                    style: const TextStyle(fontSize: 20),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 10),
          ...tasks.map((task) {
            return Card(
              child: SizedBox(
                width: isWideScreen(context)
                    ? (screenWidth(context) - 500) / 3
                    : screenWidth(context),
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Text(
                    task.name,
                  ),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}
