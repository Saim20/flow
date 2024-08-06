import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:third_eye/services/data_controller.dart';
import 'package:third_eye/helpers/date_time_helpers.dart';
import 'package:third_eye/helpers/responsiveness.dart';
import 'package:third_eye/models/task.dart';
import 'package:third_eye/pages/create_task_view.dart';
import 'package:third_eye/pages/task_details_view.dart';
import 'package:third_eye/data/theme.dart';
import 'package:third_eye/widgets/loading_icon_button.dart';

class TaskCard extends StatelessWidget {
  const TaskCard({
    super.key,
    required this.task,
  });

  final Task task;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
        listenable: dataController,
        builder: (context, child) {
          Task task = dataController.tasks[this.task.id]!;
          return InkWell(
            onTap: () {
              context.push(TaskViewPage.routeName, extra: task);
            },
            child: SizedBox(
              width: isWideScreen(context) ? 430 : screenWidth(context),
              child: Card(
                color: task.completed ? Colors.green[200] : null,
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              task.name,
                              style: const TextStyle(
                                fontSize: 16,
                              ),
                            ),
                          ),
                          Row(
                            children: [
                              LoadingIconButton(
                                onPressed: () {
                                  task.completed = !task.completed;
                                  dataController.updateTask(task);
                                },
                                icon: Icon(
                                  task.completed ? Icons.cancel : Icons.check,
                                  color: task.completed
                                      ? Colors.grey[600]
                                      : Colors.green,
                                ),
                              ),
                              // ? Popup menu
                              PopupMenuButton(
                                color: Colors.grey[600],
                                itemBuilder: (context) {
                                  return const [
                                    PopupMenuItem(
                                      value: 'edit',
                                      child: Text('Edit'),
                                    ),
                                    PopupMenuItem(
                                      value: 'delete',
                                      child: Text('Delete'),
                                    ),
                                  ];
                                },
                                onSelected: (String value) {
                                  switch (value) {
                                    case 'delete':
                                      showDialog(
                                          context: context,
                                          builder: (context) {
                                            return AlertDialog(
                                              title: const Text('Delete Task'),
                                              content: const Text(
                                                  'Are you sure you want to delete this task?'),
                                              actions: [
                                                TextButton(
                                                  onPressed: () {
                                                    Navigator.pop(context);
                                                  },
                                                  child: const Text('Cancel'),
                                                ),
                                                TextButton(
                                                  onPressed: () {
                                                    dataController
                                                        .deleteTask(task);
                                                    Navigator.pop(context);
                                                  },
                                                  child: const Text('Delete'),
                                                ),
                                              ],
                                            );
                                          });
                                      break;
                                    case 'edit':
                                      context.push(CreateTaskView.routeName,
                                          extra: {'task': task});
                                      break;
                                  }
                                },
                              ),
                            ],
                          ),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            'Deadline: ${dateTimeToFormattedString(task.deadline)}',
                            style: TextStyle(
                              fontSize: 13,
                              color: task.deadline.isBefore(DateTime.now())
                                  ? Colors.red[400]
                                  : textColor,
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
        });
  }
}
