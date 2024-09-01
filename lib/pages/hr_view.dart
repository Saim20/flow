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
              const SizedBox(height: 20.0),
              ListView.builder(
                shrinkWrap: true,
                itemCount: dataController.members.length,
                itemBuilder: (BuildContext context, int index) {
                  final member = dataController.members.values.elementAt(index);
                  return ListTile(
                    leading: CircleAvatar(
                      foregroundImage: NetworkImage(member.profilePictureUrl ??
                          'https://cdn-icons-png.flaticon.com/512/9187/9187604.png'),
                    ),
                    title: Text(member.name),
                    subtitle: Text(member.email),
                    onTap: () {
                      context.push(
                        EmployeeEditView.routeName,
                        extra: member,
                      );
                    },
                  );
                },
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
