import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:third_eye/models/process.dart';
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
        children: [
          ElevatedButton.icon(
            onPressed: () {
              context.push(CreateClientView.routeName, extra: {
                'process': process,
                'stage': stage,
              });
            },
            label: const Text('Add Client'),
            icon: const Icon(Icons.add),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: stage.projects.length,
              itemBuilder: (context, index) {
                return ProjectDetails(
                  project: stage.projects[index],
                  process: process,
                  isClient: true,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
