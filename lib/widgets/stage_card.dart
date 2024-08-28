import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flow/services/data_controller.dart';
import 'package:flow/models/process.dart';
import 'package:flow/pages/stage_details_view.dart';

class StageCard extends StatelessWidget {
  const StageCard({super.key, required this.stage, required this.process});

  final Process process;
  final Stage stage;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 10, top: 10),
      child: SizedBox(
        height: 320,
        width: 250,
        child: Column(
          children: [
            SizedBox(
              width: 250,
              height: 70,
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.only(left: 20),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        height: 30,
                        width: 30,
                        decoration: BoxDecoration(
                          color: stage.color,
                          borderRadius: BorderRadius.circular(50),
                        ),
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              stage.name,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 19,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(
              height: 5,
            ),
            SizedBox(
              width: 250,
              height: 240,
              child: Card(
                color: Theme.of(context).colorScheme.secondary,
                child: InkWell(
                  onTap: () {
                    context.push(StageDetailsView.routeName,
                        extra: {'process': process, 'stage': stage});
                  },
                  child: ListView(
                    children: [
                      const SizedBox(
                        height: 8,
                      ),
                      ...stage.getClients(dataController).map(
                            (project) => Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 8),
                              child: Card(
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Text(
                                    project.name,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 15,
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
            ),
          ],
        ),
      ),
    );
  }
}
