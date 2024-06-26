import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:third_eye/src/helpers/date_time_helpers.dart';
import 'package:third_eye/src/helpers/styles.dart';
import 'package:third_eye/src/pages/setter/task/task_details_view.dart';
import 'package:third_eye/src/theme.dart';

enum Status { notStarted, inProgress, completed }

class ProjectSchedulerCard extends StatelessWidget {
  const ProjectSchedulerCard(
      {super.key,
      required this.taskName,
      required this.dept,
      required this.date,
      required this.status,
      required this.priority,
      required this.projectName,
      required this.assignedUsers});
  final String taskName;
  final String projectName;
  final String dept;
  final DateTime date;
  final String status;
  final int priority;
  final List<String> assignedUsers;

  @override
  Widget build(BuildContext context) {
    TextStyle sectionTextStyle = const TextStyle(fontWeight: FontWeight.bold);
    return Row(
      children: [
        Expanded(
          child: Card(
            color: const Color.fromARGB(255, 227, 243, 255),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        'Task: ',
                        style: sectionTextStyle,
                      ),
                      Text(taskName),
                      Expanded(child: Container()),
                      PriorityIndicator(priority: priority)
                    ],
                  ),
                  Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                'Department: ',
                                style: sectionTextStyle,
                              ),
                              Text(dept),
                            ],
                          ),
                          Row(
                            children: [
                              Text(
                                'Deadline: ',
                                style: sectionTextStyle,
                              ),
                              Text(dateTimeToFormattedString(date)),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(width: 20),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                'Project: ',
                                style: sectionTextStyle,
                              ),
                              Text(
                                projectName,
                                maxLines: 3,
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Text(
                                'Status: ',
                                style: sectionTextStyle,
                              ),
                              Text(
                                status,
                                maxLines: 3,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Assigned: ',
                        style: sectionTextStyle,
                      ),
                      Expanded(
                        child: Wrap(
                          direction: Axis.horizontal,
                          children: assignedUsers
                              .map((user) => UserHandle(name: user))
                              .toList(),
                        ),
                      ),
                      //UserHandle(name: "Saim"),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(10),
          child: SizedBox(
            width: 115,
            child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                mainAxisSize: MainAxisSize.min,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      GoRouter.of(context)
                          .push(TaskViewPage.routeName, extra: taskName);
                    },
                    style: customElevatedButtonTheme.copyWith(
                      minimumSize:
                          const WidgetStatePropertyAll(Size.fromHeight(60)),
                      backgroundColor: WidgetStatePropertyAll(
                        Colors.grey.shade800,
                      ),
                      foregroundColor:
                          const WidgetStatePropertyAll(Colors.white),
                    ),
                    child: const Text(
                      "Update Status",
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(height: 10),
                  ElevatedButton(
                    onPressed: () {
                      GoRouter.of(context)
                          .push(TaskViewPage.routeName, extra: taskName);
                    },
                    style: customElevatedButtonTheme.copyWith(
                      minimumSize:
                          const WidgetStatePropertyAll(Size.fromHeight(60)),
                      backgroundColor: WidgetStatePropertyAll(
                        Colors.grey.shade600,
                      ),
                      foregroundColor:
                          const WidgetStatePropertyAll(Colors.white),
                    ),
                    child: const Text(
                      "Raise Issue",
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(height: 10),
                  ElevatedButton(
                    onPressed: () {
                      GoRouter.of(context)
                          .push(TaskViewPage.routeName, extra: taskName);
                    },
                    style: customElevatedButtonTheme.copyWith(
                      minimumSize:
                          const WidgetStatePropertyAll(Size.fromHeight(60)),
                      backgroundColor: WidgetStatePropertyAll(
                        Colors.grey.shade400,
                      ),
                      foregroundColor:
                          const WidgetStatePropertyAll(Colors.white),
                    ),
                    child: const Text(
                      "Comment",
                      textAlign: TextAlign.center,
                    ),
                  ),
                ]),
          ),
        ),
      ],
    );
  }
}

class PriorityIndicator extends StatelessWidget {
  const PriorityIndicator({super.key, required this.priority});
  final int priority;
  @override
  Widget build(BuildContext context) {
    return //circular indicator with text
        Container(
      width: 20,
      height: 20,
      decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: //if priority is 1, color is red, if priority is 2, color is yellow, if priority is more than 2, color is green
              priority > 2
                  ? Colors.green
                  : priority == 1
                      ? Colors.red
                      : Colors.yellow.shade700),
      child: Center(
          child: Text(
        priority.toString(),
        style: const TextStyle(color: Colors.white),
      )),
    );
  }
}

class UserHandle extends StatelessWidget {
  const UserHandle({super.key, required this.name});
  final String name;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: ElevatedButton(
        onPressed: () {
          //TODO: go to user profile
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white,
          minimumSize: const Size(0, 0),
        ), //TODO make button style
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.person,
              color: Colors.blue.shade200,
            ),
            const SizedBox(width: 5),
            Text(
              name,
              style: TextStyle(color: textColor),
            ),
          ],
        ),
      ),
    );
  }
}
