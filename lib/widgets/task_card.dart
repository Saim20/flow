import 'package:flow/constants/theme.dart';
import 'package:flow/helpers/colors.dart';
import 'package:flow/helpers/result_processor.dart';
import 'package:flow/services/tasks_controller.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flow/helpers/date_time_helpers.dart';
import 'package:flow/helpers/responsiveness.dart';
import 'package:flow/models/task.dart';
import 'package:flow/pages/create_task_view.dart';
import 'package:flow/pages/task_details_view.dart';
import 'package:flow/widgets/loading_icon_button.dart';

class TaskCard extends StatelessWidget {
  const TaskCard({
    super.key,
    required this.task,
  });

  final Task task;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
        listenable: tasksController,
        builder: (context, child) {
          late Task task;
          if (this.task.projectId != null) {
            task = tasksController.projectTasks[this.task.id]!;
          } else if (this.task.processId != null) {
            task = tasksController.processTasks[this.task.id]!;
          } else {
            task = tasksController.departmentTasks[this.task.id]!;
          }
          return InkWell(
            onTap: () {
              context.push(TaskDetailsView.routeName, extra: task);
            },
            child: SizedBox(
              width: isWideScreen(context) ? 430 : screenWidth(context),
              child: Card(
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
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 16,
                              ),
                            ),
                          ),
                          Row(
                            children: [
                              LoadingIconButton(
                                onPressed: () async {
                                  task.status == 'Issue Raised'
                                      ? task.status = 'Not Started'
                                      : task.status = 'Issue Raised';
                                  tasksController.updateTask(task);
                                },
                                icon: Icon(
                                  task.status == 'Issue Raised'
                                      ? Icons.info
                                      : Icons.info_outline,
                                  color: task.status == 'Issue Raised'
                                      ? Colors.red
                                      : Colors.grey[600],
                                ),
                              ),
                              LoadingIconButton(
                                onPressed: () async {
                                  task.status == 'Completed'
                                      ? task.status = 'Ongoing'
                                      : task.status = 'Completed';
                                  tasksController.updateTask(task);
                                },
                                icon: Icon(
                                  task.status == 'Completed'
                                      ? Icons.cancel
                                      : Icons.check,
                                  color: task.status == 'Completed'
                                      ? Colors.grey[600]
                                      : Colors.green,
                                ),
                              ),
                              // ? Popup menu
                              PopupMenuButton(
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
                                                  onPressed: () async {
                                                    String result =
                                                        await tasksController
                                                            .deleteTask(task);
                                                    resultProcessor(
                                                        result: result,
                                                        successMessage:
                                                            'Deleted task',
                                                        context: context);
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
                                          extra: {
                                            'task': task,
                                          });
                                      break;
                                  }
                                },
                              ),
                            ],
                          ),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              color: getTaskStatusColor(task),
                              borderRadius: BorderRadius.circular(5),
                            ),
                            width: 70,
                            height: 10,
                          ),
                          Text(
                            'Deadline: ${dateTimeToFormattedString(task.deadline)}',
                            style: TextStyle(
                              fontSize: 13,
                              color: task.deadline.isBefore(DateTime.now())
                                  ? Colors.red[400]
                                  : blue5,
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
