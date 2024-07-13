import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:third_eye/controllers/data_controller.dart';
import 'package:third_eye/helpers/date_time_helpers.dart';
import 'package:third_eye/helpers/responsiveness.dart';
import 'package:third_eye/models/task.dart';
import 'package:third_eye/pages/create_task_view.dart';
import 'package:third_eye/pages/task_details_view.dart';
import 'package:third_eye/theme.dart';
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
                                      ? Colors.red
                                      : Colors.green,
                                ),
                              ),
                              IconButton(
                                onPressed: () {
                                  context.push(CreateTaskView.routeName,
                                      extra: {'task': task});
                                },
                                icon: const Icon(Icons.edit),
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
