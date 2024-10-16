import 'package:flow/constants/theme.dart';
import 'package:flow/helpers/styles.dart';
import 'package:flow/models/process.dart';
import 'package:flow/pages/create_process_view.dart';
import 'package:flow/constants/navigation_data.dart';
import 'package:flow/pages/home_view/scheduler.dart';
import 'package:flow/services/processes_controller.dart';
import 'package:flow/widgets/stage_card.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ProcessDetails extends StatelessWidget {
  const ProcessDetails({
    super.key,
    required this.process,
  });

  final Process process;

  @override
  Widget build(BuildContext context) {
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
                  color: blue5,
                ),
              ),
              const SizedBox(width: 10),
              IconButton.filled(
                color: Colors.white,
                onPressed: () {
                  context.push(CreateProcessView.routeName, extra: process);
                },
                icon: const Icon(Icons.edit),
              ),
              const SizedBox(width: 10),
              IconButton.filled(
                color: Colors.white,
                onPressed: () {
                  showDialog(
                      context: context,
                      builder: (context) {
                        return AlertDialog(
                          title: const Text('Delete Process'),
                          content: const Text(
                              'This will delete the process and all of its underlying projects. Are you sure?'),
                          actions: [
                            TextButton(
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              child: const Text('Cancel'),
                            ),
                            TextButton(
                              onPressed: () {
                                processesController.deleteProcess(process);
                                Navigator.pop(context);
                              },
                              child: const Text('Delete'),
                            ),
                          ],
                        );
                      });
                },
                icon: const Icon(Icons.delete),
              ),
              const Spacer(),
              ElevatedButton.icon(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      return ProjectFilterAlert(
                        process: process,
                      );
                    },
                  );
                },
                icon: const Icon(Icons.filter_alt),
                label: const Text('Filter & Sort'),
              ),
            ],
          ),
        ),
        SizedBox(
          height: 340,
          child: ListView(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            children: [
              const SizedBox(
                width: defaultPadding,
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
  }
}
