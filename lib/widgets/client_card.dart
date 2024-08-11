import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:third_eye/services/data_controller.dart';
import 'package:third_eye/models/client.dart';
import 'package:third_eye/models/process.dart';
import 'package:third_eye/pages/create_client_view.dart';
import 'package:third_eye/pages/create_task_view.dart';

class ClientCard extends StatelessWidget {
  const ClientCard({
    super.key,
    required this.client,
    this.process,
  });

  final Client client;
  final Process? process;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Row(
          children: [
            Expanded(
              child: Text(
                client.name,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(width: 10),
            IconButton.filled(
              color: Colors.white,
              onPressed: () {
                context.push(CreateClientView.routeName,
                    extra: {'client': client, 'process': process});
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
                        title: const Text('Delete Project'),
                        content: const Text(
                            'This will delete the project and all of its tasks. Are you sure?'),
                        actions: [
                          TextButton(
                            onPressed: () {
                              // Pop the dialog
                              Navigator.of(context).pop();
                            },
                            child: const Text('Cancel'),
                          ),
                          TextButton(
                            onPressed: () {
                              dataController.deleteClient(client);
                              // Pop the dialog
                              Navigator.of(context).pop();
                            },
                            child: const Text('Delete'),
                          ),
                        ],
                      );
                    });
              },
              icon: const Icon(Icons.delete),
            ),
            const SizedBox(width: 10),
            IconButton.filled(
              color: Colors.white,
              onPressed: () {
                context
                    .push(CreateTaskView.routeName, extra: {'project': client});
              },
              icon: const Icon(Icons.add),
            ),
          ],
        ),
      ),
    );
  }
}
