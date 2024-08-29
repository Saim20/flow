import 'package:flow/pages/create_task_view.dart';
import 'package:flow/widgets/stage_task_card.dart';
import 'package:flow/widgets/task_card.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flow/services/data_controller.dart';
import 'package:flow/helpers/styles.dart';
import 'package:flow/models/process.dart';
import 'package:flow/pages/create_client_view.dart';
import 'package:flow/widgets/client_card.dart';

class StageDetailsView extends StatefulWidget {
  const StageDetailsView({
    super.key,
    required this.process,
    required this.stage,
  });

  final Process process;
  final Stage stage;

  static const String routeName = '/process';

  @override
  State<StageDetailsView> createState() => _StageDetailsViewState();
}

class _StageDetailsViewState extends State<StageDetailsView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.process.name),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
                defaultPadding, defaultPadding10, defaultPadding, 0),
            child: Text('Stage ${widget.stage.name}',
                style: const TextStyle(
                  fontSize: 22,
                )),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(
                defaultPadding, defaultPadding10, defaultPadding, 0),
            child: Text(widget.stage.description,
                style: const TextStyle(
                  fontSize: 18,
                )),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(
                horizontal: defaultPadding, vertical: defaultPadding10),
            child: Row(
              children: [
                ElevatedButton.icon(
                  onPressed: () {
                    context.push(CreateClientView.routeName, extra: {
                      'process': widget.process,
                      'stage': widget.stage,
                    });
                  },
                  label: const Text('Add Client'),
                  icon: const Icon(Icons.add),
                ),
                const SizedBox(width: 10),
                ElevatedButton.icon(
                  onPressed: () {
                    context.push(CreateTaskView.routeName, extra: {
                      'process': widget.process,
                      'currentStage': widget.stage.name,
                    });
                  },
                  label: const Text('Add Task'),
                  icon: const Icon(Icons.add),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          ListenableBuilder(
            listenable: dataController,
            builder: (context, child) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.fromLTRB(
                        defaultPadding, defaultPadding10, defaultPadding, 0),
                    child: Text(
                      'Clients',
                      style: TextStyle(
                        fontSize: 22,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  ...widget.stage.getClients(dataController).map(
                    (client) {
                      return Padding(
                        padding: const EdgeInsets.fromLTRB(defaultPadding,
                            defaultPadding10, defaultPadding, 0),
                        child: ClientCard(
                          client: client,
                          process: widget.process,
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 10),
                  const Padding(
                    padding: EdgeInsets.fromLTRB(
                        defaultPadding, defaultPadding10, defaultPadding, 0),
                    child: Text(
                      'Tasks',
                      style: TextStyle(
                        fontSize: 22,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  ...widget.stage.getTasks(dataController).map(
                    (task) {
                      return Padding(
                        padding: const EdgeInsets.fromLTRB(defaultPadding,
                            defaultPadding10, defaultPadding, 0),
                        child: StageTaskCard(
                          task: task,
                        ),
                      );
                    },
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
