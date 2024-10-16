import 'package:flow/constants/theme.dart';
import 'package:flow/helpers/responsiveness.dart';
import 'package:flow/helpers/styles.dart';
import 'package:flow/models/task.dart';
import 'package:flow/pages/task_details_view.dart';
import 'package:flow/services/tasks_controller.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class TasksOverview extends StatefulWidget {
  const TasksOverview({super.key});

  @override
  State<TasksOverview> createState() => _TasksOverviewState();
}

class _TasksOverviewState extends State<TasksOverview> {
  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
        listenable: tasksController,
        builder: (context, child) {
          var children = [
            TaskColumn(
              title: 'Tasks Not Started',
              color: Colors.grey,
              tasks: tasksController.getAllNotStartedTasks(),
            ),
            TaskColumn(
              title: 'Ongoing Tasks',
              color: Colors.blue,
              tasks: tasksController.getAllOngoingTasks(),
            ),
            TaskColumn(
              title: 'Completed Tasks',
              color: Colors.green,
              tasks: tasksController.getAllCompletedTasks(),
            ),
            TaskColumn(
              title: 'Tasks with issues',
              color: Colors.red,
              tasks: tasksController.getAllTasksWithIssues(),
            ),
          ];
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: defaultPadding),
            child: isWideScreenV2(context)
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
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
              side: const BorderSide(width: 0, color: Colors.transparent),
            ),
            color: Colors.grey[300],
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
              child: SizedBox(
                width: isWideScreenV2(context)
                    ? ((screenWidth(context) - 460) / 4) - 40
                    : screenWidth(context),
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
                      style: const TextStyle(
                          fontSize: 20, fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
              ),
            ),
          ),
          ...tasks.map((task) {
            return Padding(
              padding: const EdgeInsets.fromLTRB(0, 5, 0, 0),
              child: InkWell(
                onTap: () {
                  context.push(TaskDetailsView.routeName, extra: task);
                },
                child: Card(
                  color: blue2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: SizedBox(
                    width: isWideScreenV2(context)
                        ? (screenWidth(context) - 460) / 4
                        : screenWidth(context),
                    height: 80,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            task.name,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                    ),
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
