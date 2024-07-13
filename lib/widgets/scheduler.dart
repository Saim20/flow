import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:third_eye/controllers/data.dart';
import 'package:third_eye/controllers/data_controller.dart';
import 'package:third_eye/helpers/styles.dart';
import 'package:third_eye/pages/create_process_view.dart';
import 'package:third_eye/pages/create_project_view.dart';
import 'package:third_eye/widgets/project_details.dart';
import 'package:third_eye/widgets/stage_card.dart';


class Scheduler extends StatelessWidget {
  const Scheduler({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
        listenable: dataController,
        builder: (context, child) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(
                    horizontal: defaultPadding30, vertical: 10),
                child: Row(
                  children: [
                    ElevatedButton.icon(
                      onPressed: () {
                        context.push(CreateProjectView.routeName);
                      },
                      icon: const Icon(Icons.add),
                      label: const Text('Add Project'),
                    ),
                    const SizedBox(width: 10),
                    ElevatedButton.icon(
                      onPressed: () {
                        context.push(CreateProcessView.routeName);
                      },
                      icon: const Icon(Icons.add),
                      label: const Text('Add Process'),
                    ),
                  ],
                ),
              ),
              ...dataController.processes.values.map(
                (process) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: sp),
                        child: Row(
                          children: [
                            Text(
                              process.name,
                              style: const TextStyle(
                                fontSize: 25,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(width: 10),
                            IconButton.filled(
                              color: Colors.white,
                              onPressed: () {
                                context.push(CreateProcessView.routeName,
                                    extra: process);
                              },
                              icon: const Icon(Icons.edit),
                            )
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 340,
                        child: ListView(
                          scrollDirection: Axis.horizontal,
                          physics: const BouncingScrollPhysics(),
                          children: [
                            SizedBox(
                              width: sp,
                            ),
                            ...process.stages.map(
                              (stage) => StageCard(
                                stage: stage,
                                process: process,
                              ),
                            )
                          ],
                        ),
                      ),
                    ],
                  );
                },
              ),
              ...(dataController.projects.values.where((project) {
                return project.processId == null;
              }).toList())
                  .map((project) {
                return ProjectDetails(
                  project: project,
                );
              }),
            ],
          );
        });
  }
}
