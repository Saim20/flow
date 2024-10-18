import 'package:flow/helpers/styles.dart';
import 'package:flow/pages/lead_details_view.dart';
import 'package:flow/pages/employee/employee_edit_view.dart';
import 'package:flow/services/data/data_controller.dart';
import 'package:flow/services/processes_controller.dart';
import 'package:flow/widgets/section_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

class Tables extends StatefulWidget {
  const Tables({super.key});

  static const routeName = '/tables';

  @override
  State<Tables> createState() => _TablesState();
}

class _TablesState extends State<Tables> {
  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
        listenable: processesController,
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
                },
                suggestionsBuilder:
                    (BuildContext context, SearchController controller) {
                  return dataController.employees.values.where((member) {
                    return (member.name.toLowerCase().contains(
                              controller.text.toLowerCase(),
                            )) ||
                        (member.email.toLowerCase().contains(
                              controller.text.toLowerCase(),
                            ));
                  }).map((member) => ListTile(
                        title: Text(member.name),
                        subtitle: Text(member.email),
                        onTap: () {
                          controller.closeView(member.name);
                          context.push(
                            EmployeeEditView.routeName,
                            extra: member,
                          );
                        },
                      ));
                },
              ),
              const SizedBox(height: 20.0),
              SectionHeader(title: 'Employees'),
              Padding(
                padding: const EdgeInsets.all(defaultPadding),
                child: Table(
                  columnWidths: const {
                    0: FlexColumnWidth(1.5),
                    1: FlexColumnWidth(2),
                    2: FlexColumnWidth(9),
                    3: FlexColumnWidth(1.5),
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
                    // * table row for padding space
                    TableRow(children: [
                      TableCell(
                        child: const Text(''),
                      ),
                      TableCell(
                        child: const Text(''),
                      ),
                      TableCell(
                        child: const Text(''),
                      ),
                      TableCell(
                        child: const Text(''),
                      ),
                    ]),
                    for (final member in dataController.employees.values)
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
                            child: Row(
                              children: [
                                Text(member.email),
                                const SizedBox(width: 10),
                                IconButton(
                                  onPressed: () {
                                    Clipboard.setData(
                                      ClipboardData(text: member.email),
                                    );
                                  },
                                  icon: Icon(Icons.copy),
                                ),
                              ],
                            ),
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
              // * view all leads
              const SizedBox(height: 20),
              SectionHeader(title: 'Leads'),
              const SizedBox(height: 20),
              ListView.builder(
                shrinkWrap: true,
                itemCount: processesController.leads.length,
                itemBuilder: (BuildContext context, int index) {
                  final leads =
                      processesController.leads.values.elementAt(index);
                  return ListTile(
                    title: Text(leads.name),
                    subtitle: Text(leads.industry ?? 'No industry'),
                    onTap: () {
                      context.push(
                        LeadDetailsView.routeName,
                        extra: leads,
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
