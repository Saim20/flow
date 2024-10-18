import 'package:flow/constants/static_data.dart';
import 'package:flow/helpers/date_time_helpers.dart';
import 'package:flow/helpers/responsiveness.dart';
import 'package:flow/helpers/result_processor.dart';
import 'package:flow/helpers/styles.dart';
import 'package:flow/models/employee.dart';
import 'package:flow/pages/employee/widgets/edit_row.dart';
import 'package:flow/services/data/data_controller.dart';
import 'package:flow/widgets/section_header.dart';
import 'package:flutter/material.dart';

class BasicInformationTab extends StatefulWidget {
  const BasicInformationTab({
    super.key,
    required this.member,
  });

  final Employee member;

  @override
  State<BasicInformationTab> createState() => _BasicInformationTabState();
}

class _BasicInformationTabState extends State<BasicInformationTab> {
  // * Text Editing Controllers
  final TextEditingController nameController = TextEditingController();
  final TextEditingController employeeIdController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController supervisorController = TextEditingController();

  // * Dropdown values
  String? department;
  String? designation;
  String? jobStatus;

  // * Dates
  DateTime? joiningDate;

  bool isEditing = false;
  bool isSaving = false;

  late Employee toUpdate;
  @override
  void initState() {
    toUpdate = widget.member;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
          horizontal: defaultPadding, vertical: defaultPadding10),
      child: ListView(
        children: [
          ListenableBuilder(
            listenable: dataController,
            builder: (context, child) {
              Employee member = dataController.getEmployee(widget.member.id)!;
              nameController.text = member.name;
              employeeIdController.text = member.employeeId ?? '';
              designation = member.designation ?? 'N/A';
              department = member.department;
              phoneController.text = member.phone ?? '';
              emailController.text = member.email;
              jobStatus = member.jobStatus;
              joiningDate = member.joiningDate;
              return Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SectionHeader(title: 'Basic Information'),
                      ToggleButtons(
                          isSelected: [isEditing],
                          onPressed: (index) async {
                            setState(() {
                              isSaving = true;
                            });
                            if (isEditing) {
                              final String result =
                                  await dataController.updateEmployee(toUpdate);
                              resultProcessor(
                                result: result,
                                successMessage: 'Saved',
                                context: context,
                              );
                            }
                            setState(() {
                              isSaving = false;
                              isEditing = !isEditing;
                            });
                          },
                          children: [
                            isSaving
                                ? CircularProgressIndicator()
                                : Icon(Icons.edit)
                          ]),
                    ],
                  ),
                  SizedBox(height: 20),
                  Wrap(
                    children: [
                      if (!isWideScreenV2(context))
                        SizedBox(
                          height: 200,
                          child: Center(
                            child: CircleAvatar(
                              radius: 70,
                              foregroundImage: NetworkImage(member
                                      .profilePictureUrl ??
                                  'https://cdn-icons-png.flaticon.com/512/9187/9187604.png'),
                            ),
                          ),
                        ),
                      SizedBox(
                        width: isWideScreenV2(context)
                            ? screenWidth(context) * .32
                            : screenWidth(context),
                        child: Column(
                          children: [
                            editRow(
                              'Name',
                              nameController,
                              (value) {
                                toUpdate.name = value;
                              },
                              isEditing,
                            ),
                            const SizedBox(height: 10),
                            editRow(
                              'Employee ID',
                              employeeIdController,
                              (value) {
                                toUpdate.employeeId = value;
                              },
                              isEditing,
                            ),
                            const SizedBox(height: 10),
                            Row(
                              children: [
                                SizedBox(
                                  width: 100,
                                  child: Text(
                                    'Designation',
                                    style: const TextStyle(
                                        fontWeight: FontWeight.bold),
                                  ),
                                ),
                                Text(' : '),
                                Expanded(
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 8),
                                    child: DropdownButton(
                                      isDense: true,
                                      isExpanded: true,
                                      value: designation,
                                      items: [
                                        ...dataController.designations,
                                        'N/A'
                                      ].map(
                                        (e) {
                                          return DropdownMenuItem(
                                            value: e,
                                            child: Text(e),
                                          );
                                        },
                                      ).toList(),
                                      onChanged: isEditing
                                          ? (value) {
                                              setState(() {
                                                toUpdate.designation =
                                                    value as String;
                                              });
                                            }
                                          : null,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Row(
                              children: [
                                SizedBox(
                                  width: 100,
                                  child: Text(
                                    'Department',
                                    style: const TextStyle(
                                        fontWeight: FontWeight.bold),
                                  ),
                                ),
                                Text(' : '),
                                Expanded(
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 8),
                                    child: DropdownButton(
                                      isDense: true,
                                      isExpanded: true,
                                      value: department,
                                      items: [
                                        ...dataController.departments,
                                        if (!dataController.departments
                                            .contains('Other'))
                                          'Other',
                                      ].map(
                                        (e) {
                                          return DropdownMenuItem(
                                            value: e,
                                            child: Text(e),
                                          );
                                        },
                                      ).toList(),
                                      onChanged: isEditing
                                          ? (value) {
                                              setState(() {
                                                toUpdate.department =
                                                    value as String;
                                              });
                                            }
                                          : null,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            editRow(
                              'Phone',
                              phoneController,
                              (value) {
                                toUpdate.phone = value;
                              },
                              isEditing,
                              isNumber: true,
                            ),
                            const SizedBox(height: 10),
                            editRow(
                              'Email',
                              emailController,
                              (value) {
                                toUpdate.email = value;
                              },
                              isEditing,
                            ),
                            const SizedBox(height: 10),
                            Row(
                              children: [
                                SizedBox(
                                  width: 100,
                                  child: Text(
                                    'Job Status',
                                    style: const TextStyle(
                                        fontWeight: FontWeight.bold),
                                  ),
                                ),
                                Text(' : '),
                                Expanded(
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 8),
                                    child: DropdownButton(
                                      isDense: true,
                                      isExpanded: true,
                                      value: jobStatus,
                                      items: jobStatuses.map(
                                        (e) {
                                          return DropdownMenuItem(
                                            value: e,
                                            child: Text(e),
                                          );
                                        },
                                      ).toList(),
                                      onChanged: isEditing
                                          ? (value) {
                                              setState(() {
                                                toUpdate.jobStatus =
                                                    value as String;
                                              });
                                            }
                                          : null,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Row(
                              children: [
                                SizedBox(
                                  width: 100,
                                  child: Text(
                                    'Joining Date',
                                    style: const TextStyle(
                                        fontWeight: FontWeight.bold),
                                  ),
                                ),
                                Text(' : '),
                                Text(
                                  joiningDate == null
                                      ? ' Not Set'
                                      : ' ${dateTimeToDDMMMMYYYY(joiningDate!)}',
                                ),
                                const SizedBox(width: 10),
                                ElevatedButton.icon(
                                  onPressed: !isEditing
                                      ? null
                                      : () {
                                          showDatePicker(
                                            context: context,
                                            initialDate:
                                                joiningDate ?? DateTime.now(),
                                            firstDate: DateTime(2000),
                                            lastDate: DateTime.now()
                                                .add(Duration(days: 30)),
                                          ).then((value) {
                                            if (value != null) {
                                              joiningDate = value;
                                              toUpdate.joiningDate = value;
                                              setState(() {});
                                            }
                                          });
                                        },
                                  style: ButtonStyle(
                                    foregroundColor: WidgetStatePropertyAll(
                                      !isEditing ? Colors.grey[300] : null,
                                    ),
                                    backgroundColor: WidgetStatePropertyAll(
                                      !isEditing ? Colors.grey[500] : null,
                                    ),
                                  ),
                                  label: Text('Set Date'),
                                  icon: Icon(Icons.calendar_today),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Row(
                              children: [
                                SizedBox(
                                  width: 100,
                                  child: Text(
                                    'Supervisor',
                                    style: const TextStyle(
                                        fontWeight: FontWeight.bold),
                                  ),
                                ),
                                Text(' : '),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10),
                                  child: SearchAnchor(
                                    builder: (BuildContext context,
                                        SearchController controller) {
                                      controller.text =
                                          member.supervisorId == null
                                              ? ''
                                              : dataController
                                                  .getEmployee(
                                                      member.supervisorId!)!
                                                  .name;
                                      return SearchBar(
                                        enabled: isEditing,
                                        controller: controller,
                                        constraints: BoxConstraints(
                                          maxHeight: 50,
                                          maxWidth: 300,
                                        ),
                                        onTap: () {
                                          controller.openView();
                                        },
                                        onChanged: (_) {
                                          if (isEditing) controller.openView();
                                        },
                                        leading: const Icon(Icons.search),
                                        trailing: const <Widget>[],
                                      );
                                    },
                                    suggestionsBuilder: (BuildContext context,
                                        SearchController controller) {
                                      return dataController.employees.values
                                          .where(
                                        (member) {
                                          return (member.name
                                                  .toLowerCase()
                                                  .contains(
                                                    controller.text
                                                        .toLowerCase(),
                                                  )) ||
                                              (member.email
                                                  .toLowerCase()
                                                  .contains(
                                                    controller.text
                                                        .toLowerCase(),
                                                  ));
                                        },
                                      ).map(
                                        (e) => ListTile(
                                          title: Text(e.name),
                                          subtitle: Text(e.email),
                                          onTap: () {
                                            controller.closeView(e.name);
                                            toUpdate.supervisorId = e.id;
                                          },
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      if (isWideScreenV2(context))
                        SizedBox(
                          width: screenWidth(context) * .35,
                          height: 250,
                          child: Center(
                            child: CircleAvatar(
                              radius: 70,
                              foregroundImage: NetworkImage(member
                                      .profilePictureUrl ??
                                  'https://cdn-icons-png.flaticon.com/512/9187/9187604.png'),
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
