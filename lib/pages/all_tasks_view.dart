import 'package:flutter/material.dart';
import 'package:third_eye/controllers/data_controller.dart';
import 'package:third_eye/models/project.dart';
import 'package:third_eye/widgets/task_card.dart';

class AllTasksView extends StatefulWidget {
  const AllTasksView({
    super.key,
    required this.project,
  });

  static const routeName = '/all_tasks';

  final Project project;

  @override
  State<AllTasksView> createState() => _AllTasksViewState();
}

class _AllTasksViewState extends State<AllTasksView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.project.name),
      ),
      body: ListenableBuilder(
        listenable: dataController,
        builder: (context,child) {
          return ListView(
            children: [
              for (var task in widget.project.getTasks(dataController))
                if (task.projectId == widget.project.id)
                  TaskCard(
                    task: task,
                  ),
            ],
          );
        }
      ),
    );
  }
}
