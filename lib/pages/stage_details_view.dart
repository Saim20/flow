import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:third_eye/services/data_controller.dart';
import 'package:third_eye/helpers/styles.dart';
import 'package:third_eye/models/process.dart';
import 'package:third_eye/pages/create_client_view.dart';
import 'package:third_eye/widgets/client_card.dart';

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
            padding: const EdgeInsets.symmetric(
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
                return Expanded(
                  child: ListView.builder(
                    itemCount: stage.getClients(dataController).length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: defaultPadding,
                          vertical: defaultPadding10,
                        ),
                        child: ClientCard(
                          client: stage.getClients(dataController)[index],
                          process: process,
                        ),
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
