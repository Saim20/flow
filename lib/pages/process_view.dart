import 'package:flutter/material.dart';
import 'package:third_eye/models/process.dart';

class ProcessView extends StatelessWidget {
  const ProcessView({super.key, required this.process});

  final Process process;

  static const String routeName = '/process';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(process.name),
      ),
      body: ListView.builder(
        itemCount: process.stages.length,
        itemBuilder: (context, index) {
          final stage = process.stages[index];
          return Column(
            children: [
              ListTile(
                title: Text(stage.name),
              ),
              ListView.builder(
                shrinkWrap: true,
                physics: const BouncingScrollPhysics(),
                itemCount: stage.projects.length,
                itemBuilder: (context, index) {
                  final project = stage.projects[index];
                  return ListTile(
                    title: Text(project.name),
                    trailing: IconButton(
                      icon: Icon(Icons.edit),
                      onPressed: () {
                        // Navigate to the edit page for the project
                      },
                    ),
                  );
                },
              ),
            ],
          );
        },
      ),
    );
  }
}
