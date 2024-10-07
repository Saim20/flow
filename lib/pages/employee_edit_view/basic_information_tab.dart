import 'package:flow/helpers/responsiveness.dart';
import 'package:flow/helpers/result_processor.dart';
import 'package:flow/helpers/styles.dart';
import 'package:flow/models/member.dart';
import 'package:flow/services/data/data_controller.dart';
import 'package:flow/widgets/in_place_text_editor.dart';
import 'package:flow/widgets/section_header.dart';
import 'package:flutter/material.dart';

class BasicInformationTab extends StatefulWidget {
  const BasicInformationTab({
    super.key,
    required this.member,
  });

  final Member member;

  @override
  State<BasicInformationTab> createState() => _BasicInformationTabState();
}

class _BasicInformationTabState extends State<BasicInformationTab> {
  // * Text Editing Controllers
  final TextEditingController nameController = TextEditingController();
  final TextEditingController employeeIdController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController jobStatusController = TextEditingController();
  final TextEditingController supervisorController = TextEditingController();

  // * Dropdown values
  String? department;
  String? designation;

  // * Dates
  DateTime? joiningDate;

  bool isEditing = false;
  bool isSaving = false;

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
                nameController.text = member.name;
                employeeIdController.text = member.employeeId ?? '';
                designation = member.designation ?? 'N/A';
                department = member.department;
                phoneController.text = member.phone ?? '';
                emailController.text = member.email;
                jobStatusController.text = member.jobStatus ?? '';
                joiningDate = member.joiningDate;
                supervisorController.text = member.supervisorId ?? '';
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
                                    await dataController.updateMember(member);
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
                    editRow('Name', nameController, (value) {
                      member.name = value;
                    }),
                    const SizedBox(height: 10),
                    editRow('Employee ID', employeeIdController, (value) {
                      member.employeeId = value;
                    }),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        SizedBox(
                          width: 100,
                          child: Text('Designation'),
                        ),
                        Text(' : '),
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                            child: DropdownButton(
                              isDense: true,
                              isExpanded: true,
                              value: designation,
                              items:
                                  [...dataController.designations, 'N/A'].map(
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
                                        member.designation = value as String;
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
                          child: Text('Department'),
                        ),
                        Text(' : '),
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 8),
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
                                        member.department = value as String;
                                      });
                                    }
                                  : null,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    editRow('Phone', phoneController, (value) {
                      member.phone = value;
                    }),
                    const SizedBox(height: 10),
                    editRow('Email', emailController, (value) {
                      member.email = value;
                    }),
                    const SizedBox(height: 10),
                    editRow('Job Status', jobStatusController, (value) {
                      member.jobStatus = value;
                    }),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        SizedBox(
                          width: 100,
                          child: Text('Joining Date'),
                        ),
                        Text(' : '),
                        Text(
                          joiningDate == null
                              ? ' Not Set'
                              : ' ${joiningDate!.day}/${joiningDate!.month}/${joiningDate!.year}',
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    editRow('Supervisor', supervisorController, (value) {
                      member.supervisorId = value;
                    }),
                  ],
                );
              }),
        ],
      ),
    );
  }

  Row editRow(String title, TextEditingController controller,
      Function(String value)? onchanged) {
    return Row(
      children: [
        SizedBox(
          width: 100,
          child: Text(title),
        ),
        Text(' : '),
        Expanded(
          child: InPlaceTextEditor(
            controller: controller,
            onChanged: isEditing
                ? (value) {
                    if (onchanged != null) {
                      onchanged(value);
                    }
                  }
                : null,
          ),
        ),
      ],
    );
  }
}
