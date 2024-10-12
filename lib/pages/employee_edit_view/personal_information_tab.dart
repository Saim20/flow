import 'package:flow/data/constant_data.dart';
import 'package:flow/helpers/date_time_helpers.dart';
import 'package:flow/helpers/responsiveness.dart';
import 'package:flow/helpers/result_processor.dart';
import 'package:flow/helpers/styles.dart';
import 'package:flow/models/member.dart';
import 'package:flow/pages/employee_edit_view/widgets/edit_row.dart';
import 'package:flow/data/data.dart';
import 'package:flow/services/data/data_controller.dart';
import 'package:flow/widgets/section_header.dart';
import 'package:flutter/material.dart';

class PersonalInformationTab extends StatefulWidget {
  const PersonalInformationTab({
    super.key,
    required this.member,
  });

  final Member member;

  @override
  State<PersonalInformationTab> createState() => _PersonalInformationTabState();
}

class _PersonalInformationTabState extends State<PersonalInformationTab> {
  // * Text Editing Controllers
  final TextEditingController religionController = TextEditingController();
  final TextEditingController numberOfChildrenController =
      TextEditingController();
  final TextEditingController nidController = TextEditingController();
  final TextEditingController permanentAddressController =
      TextEditingController();
  final TextEditingController fathersNameController = TextEditingController();
  final TextEditingController mothersNameController = TextEditingController();
  final TextEditingController emergencyContactNameController =
      TextEditingController();
  final TextEditingController emergencyContactRelationController =
      TextEditingController();
  final TextEditingController emergencyContactPhoneController =
      TextEditingController();

  // * Dropdown values
  String? gender;
  String? bloodGroup;
  String? maritalStatus;

  // * Dates
  DateTime? dateOfBirth;

  bool isEditing = false;
  bool isSaving = false;

  late Member toUpdate;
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
              Member member = dataController.getMember(widget.member.id)!;
              religionController.text = member.religion ?? '';
              numberOfChildrenController.text =
                  member.numberOfChildren?.toString() ?? '';
              nidController.text = member.nid ?? '';
              permanentAddressController.text = member.permanentAddress ?? '';
              fathersNameController.text = member.fathersName ?? '';
              mothersNameController.text = member.mothersName ?? '';
              emergencyContactNameController.text =
                  member.emergencyContactName ?? '';
              emergencyContactRelationController.text =
                  member.emergencyContactRelation ?? '';
              emergencyContactPhoneController.text =
                  member.emergencyContactPhone ?? '';
              bloodGroup = member.bloodGroup;
              maritalStatus = member.maritalStatus;
              gender = member.gender;
              dateOfBirth = member.dateOfBirth;
              return Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SectionHeader(title: 'Personal Information'),
                      ToggleButtons(
                          isSelected: [isEditing],
                          onPressed: (index) async {
                            setState(() {
                              isSaving = true;
                            });
                            if (isEditing) {
                              final String result =
                                  await dataController.updateMember(toUpdate);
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
                    spacing: isWideScreen(context) ? 20 : 0,
                    children: [
                      SizedBox(
                        width: isWideScreen(context)
                            ? screenWidth(context) * .35
                            : null,
                        child: Column(
                          children: [
                            editRow(
                              'Religion',
                              religionController,
                              (value) {
                                toUpdate.religion = value;
                              },
                              isEditing,
                            ),
                            const SizedBox(height: 10),
                            editRow(
                              'Number of children',
                              numberOfChildrenController,
                              (value) {
                                toUpdate.numberOfChildren = int.parse(value);
                              },
                              isEditing,
                              isNumber: true,
                            ),
                            const SizedBox(height: 10),
                            editRow(
                              'NID',
                              nidController,
                              (value) {
                                toUpdate.nid = value;
                              },
                              isEditing,
                            ),
                            const SizedBox(height: 10),
                            Row(
                              children: [
                                SizedBox(
                                  width: 100,
                                  child: Text(
                                    'Blood Group',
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
                                      value: bloodGroup,
                                      items: bloodGroups.map(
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
                                                toUpdate.bloodGroup =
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
                                    'Gender',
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
                                      value: gender,
                                      items: genders.map(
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
                                                toUpdate.gender =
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
                                    'Marital Status',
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
                                      value: maritalStatus,
                                      items: maritalStatuses.map(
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
                                                toUpdate.maritalStatus =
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
                                    'Date of Birth',
                                    style: const TextStyle(
                                        fontWeight: FontWeight.bold),
                                  ),
                                ),
                                Text(' : '),
                                Expanded(
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 8),
                                    child: Row(
                                      children: [
                                        Text(
                                          dateOfBirth == null
                                              ? ' Not Set'
                                              : ' ${dateTimeToDDMMMMYYYY(dateOfBirth!)}',
                                        ),
                                        const SizedBox(width: 10),
                                        ElevatedButton.icon(
                                          onPressed: !isEditing
                                              ? null
                                              : () {
                                                  showDatePicker(
                                                    context: context,
                                                    initialDate: dateOfBirth ??
                                                        DateTime.now(),
                                                    firstDate: DateTime(2000),
                                                    lastDate: DateTime.now()
                                                        .add(
                                                            Duration(days: 30)),
                                                  ).then((value) {
                                                    if (value != null) {
                                                      dateOfBirth = value;
                                                      toUpdate.dateOfBirth =
                                                          value;
                                                      setState(() {});
                                                    }
                                                  });
                                                },
                                          style: ButtonStyle(
                                            foregroundColor:
                                                WidgetStatePropertyAll(
                                              !isEditing
                                                  ? Colors.grey[300]
                                                  : null,
                                            ),
                                            backgroundColor:
                                                WidgetStatePropertyAll(
                                              !isEditing
                                                  ? Colors.grey[500]
                                                  : null,
                                            ),
                                          ),
                                          label: Text('Set Date'),
                                          icon: Icon(Icons.calendar_today),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                          ],
                        ),
                      ),
                      SizedBox(
                        width: isWideScreen(context)
                            ? screenWidth(context) * .35
                            : null,
                        child: Column(
                          children: [
                            editRow(
                              'Permanent Address',
                              permanentAddressController,
                              (value) {
                                toUpdate.permanentAddress = value;
                              },
                              isEditing,
                            ),
                            const SizedBox(height: 10),
                            editRow(
                              'Father\'s Name',
                              fathersNameController,
                              (value) {
                                toUpdate.fathersName = value;
                              },
                              isEditing,
                            ),
                            const SizedBox(height: 10),
                            editRow(
                              'Mother\'s Name',
                              mothersNameController,
                              (value) {
                                toUpdate.mothersName = value;
                              },
                              isEditing,
                            ),
                            const SizedBox(height: 10),
                            editRow(
                              'Emergency Contact Name',
                              emergencyContactNameController,
                              (value) {
                                toUpdate.emergencyContactName = value;
                              },
                              isEditing,
                            ),
                            const SizedBox(height: 10),
                            editRow(
                              'Emergency Contact Relation',
                              emergencyContactRelationController,
                              (value) {
                                toUpdate.emergencyContactRelation = value;
                              },
                              isEditing,
                            ),
                            const SizedBox(height: 10),
                            editRow(
                              'Emergency Contact Phone',
                              emergencyContactPhoneController,
                              (value) {
                                toUpdate.emergencyContactPhone = value;
                              },
                              isEditing,
                            ),
                            const SizedBox(height: 10),
                          ],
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
