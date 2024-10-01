import 'package:flow/data/theme.dart';
import 'package:flow/pages/lead_details_view.dart';
import 'package:flow/pages/task_details_view.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flow/services/data/data_controller.dart';
import 'package:flow/models/process.dart';
import 'package:flow/pages/stage_details_view.dart';

class StageCard extends StatelessWidget {
  const StageCard({super.key, required this.stage, required this.process});

  final Process process;
  final Stage stage;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 10, right: 5),
      child: SizedBox(
        width: 430,
        height: 320,
        child: Column(
          children: [
            InkWell(
              onTap: () {
                context.push(StageDetailsView.routeName,
                    extra: {'process': process, 'stage': stage});
              },
              child: SizedBox(
                width: 430,
                height: 70,
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.only(left: 20),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          stage.name,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.start,
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 19,
                            color: blue5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(
              height: 5,
            ),
            SizedBox(
              width: 430,
              height: 240,
              child: Card(
                child: ListView(
                  children: [
                    const SizedBox(
                      height: 8,
                    ),
                    ...stage.getLeads(dataController).map(
                          (lead) => Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                            child: InkWell(
                              onTap: () {
                                context.push(LeadDetailsView.routeName,
                                    extra: lead);
                              },
                              child: Card(
                                color: blue1,
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Text(
                                    lead.name,
                                    style: const TextStyle(
                                      fontSize: 15,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                    ...stage.getTasks(dataController).map(
                          (task) => Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                            child: InkWell(
                              onTap: () {
                                context.push(TaskDetailsView.routeName,
                                    extra: task);
                              },
                              child: Card(
                                color: blue6,
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Text(
                                    task.name,
                                    style: const TextStyle(
                                      fontSize: 15,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                    const SizedBox(
                      height: 8,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
