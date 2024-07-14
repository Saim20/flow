import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:third_eye/controllers/data_controller.dart';
import 'package:third_eye/helpers/styles.dart';
import 'package:third_eye/models/process.dart';
import 'package:third_eye/models/project.dart';
import 'package:third_eye/pages/create_client_view.dart';
import 'package:third_eye/widgets/project_details.dart';

class StageDetailsView extends StatelessWidget {
  const StageDetailsView({
    super.key,
    required this.process,
    required this.stage,
  });

  final Process process;
  final Stage stage;

  static const String routeName = '/process';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(process.name),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(
                horizontal: defaultPadding, vertical: defaultPadding10),
            child: ElevatedButton.icon(
              onPressed: () {
                context.push(CreateClientView.routeName, extra: {
                  'process': process,
                  'stage': stage,
                });
              },
              label: const Text('Add Client'),
              icon: const Icon(Icons.add),
            ),
          ),
          ListenableBuilder(
              listenable: dataController,
              builder: (context, child) {
                List<Project> projects = dataController.projects.values
                    .where((project) => (project.currentStage == stage.name &&
                        project.processId == process.id))
                    .toList();
                return Expanded(
                  child: ListView.builder(
                    itemCount: projects.length,
                    itemBuilder: (context, index) {
                      return ProjectDetails(
                        project: projects[index],
                        process: process,
                        isClient: true,
                      );
                    },
                  ),
                );
              }),
        ],
      ),
    );
  }
}
