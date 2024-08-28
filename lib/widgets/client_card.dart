import 'package:flow/pages/client_details_view.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flow/services/data_controller.dart';
import 'package:flow/models/client.dart';
import 'package:flow/models/process.dart';
import 'package:flow/pages/create_client_view.dart';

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
    return InkWell(
      onTap: () {
        context.push(ClientDetailsView.routeName, extra: client);
      },
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      client.name,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      "Industry: ${client.industry}",
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                      style: const TextStyle(
                          fontSize: 15, fontWeight: FontWeight.w300),
                    ),
                  ],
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
            ],
          ),
        ),
      ),
    );
  }
}
