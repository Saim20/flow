import 'package:flow/helpers/styles.dart';
import 'package:flow/pages/client_details_view.dart';
import 'package:flow/pages/employee_edit_view.dart';
import 'package:flow/services/data_controller.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HrView extends StatefulWidget {
  const HrView({super.key});

  static const routeName = '/hr';

  @override
  State<HrView> createState() => _HrViewState();
}

class _HrViewState extends State<HrView> {
  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
        listenable: dataController,
        builder: (context, child) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SearchAnchor(
                  builder: (BuildContext context, SearchController controller) {
                return SearchBar(
                  controller: controller,
                  padding: const MaterialStatePropertyAll<EdgeInsets>(
                      EdgeInsets.symmetric(horizontal: 16.0)),
                  onTap: () {
                    controller.openView();
                  },
                  onChanged: (_) {
                    controller.openView();
                  },
                  leading: const Icon(Icons.search),
                  trailing: const <Widget>[],
                );
              }, suggestionsBuilder:
                      (BuildContext context, SearchController controller) {
                return dataController.members.values.where((member) {
                  return (member.name.toLowerCase().contains(
                            controller.text.toLowerCase(),
                          )) ||
                      (member.email.toLowerCase().contains(
                            controller.text.toLowerCase(),
                          ));
                }).map((member) => ListTile(
                      title: Text(member.name),
                      onTap: () {
                        controller.closeView(member.name);
                        context.push(
                          EmployeeEditView.routeName,
                          extra: member,
                        );
                      },
                    ));
              }),
              const SizedBox(height: 20.0),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: defaultPadding),
                child: Text(
                  'Employees',
                  style: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(defaultPadding),
                child: Table(
                  columnWidths: const {
                    0: FlexColumnWidth(1),
                    1: FlexColumnWidth(5),
                    2: FlexColumnWidth(5),
                    3: FlexColumnWidth(1),
                  },
                  children: [
                    const TableRow(
                      children: [
                        TableCell(
                          child: Text(
                            'Picture',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 20),
                          ),
                        ),
                        TableCell(
                          child: Text(
                            'Name',
                            style: TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 20),
                          ),
                        ),
                        TableCell(
                          child: Text(
                            'Email',
                            style: TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 20),
                          ),
                        ),
                        TableCell(
                          child: Text(
                            'Actions',
                            style: TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 20),
                          ),
                        ),
                      ],
                    ),
                    for (final member in dataController.members.values)
                      TableRow(
                        children: [
                          TableCell(
                            verticalAlignment:
                                TableCellVerticalAlignment.middle,
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: CircleAvatar(
                                foregroundImage: NetworkImage(member
                                        .profilePictureUrl ??
                                    'https://cdn-icons-png.flaticon.com/512/9187/9187604.png'),
                              ),
                            ),
                          ),
                          TableCell(
                            verticalAlignment:
                                TableCellVerticalAlignment.middle,
                            child: Text(member.name),
                          ),
                          TableCell(
                            verticalAlignment:
                                TableCellVerticalAlignment.middle,
                            child: Text(member.email),
                          ),
                          TableCell(
                            verticalAlignment:
                                TableCellVerticalAlignment.middle,
                            child: IconButton(
                              icon: const Icon(Icons.edit),
                              onPressed: () {
                                context.push(
                                  EmployeeEditView.routeName,
                                  extra: member,
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                  ],
                ),
              ),
              // * view all clients
              const SizedBox(height: 20),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: defaultPadding),
                child: Text(
                  'Clients',
                  style: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              ListView.builder(
                shrinkWrap: true,
                itemCount: dataController.clients.length,
                itemBuilder: (BuildContext context, int index) {
                  final client = dataController.clients.values.elementAt(index);
                  return ListTile(
                    title: Text(client.name),
                    subtitle: Text(client.industry ?? 'No industry'),
                    onTap: () {
                      context.push(
                        ClientDetailsView.routeName,
                        extra: client,
                      );
                    },
                  );
                },
              ),
            ],
          );
        });
  }
}
