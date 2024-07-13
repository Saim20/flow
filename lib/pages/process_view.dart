import 'package:flutter/material.dart';
import 'package:third_eye/helpers/styles.dart';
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
      body: Padding(
        padding:  EdgeInsets.all(defaultPadding30),
        child: ListView.builder(
          itemCount: process.stages.length,
          itemBuilder: (context, index) {
            final stage = process.stages[index];
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(stage.name, style: blueHeadingStyle,),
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
      ),
    );
  }
}
