import 'package:flow/constants/theme.dart';
import 'package:flow/helpers/date_time_helpers.dart';
import 'package:flow/helpers/responsiveness.dart';
import 'package:flow/helpers/result_processor.dart';
import 'package:flow/helpers/styles.dart';
import 'package:flow/models/education.dart';
import 'package:flow/models/employee.dart';
import 'package:flow/services/data/data_controller.dart';
import 'package:flow/widgets/loading_button.dart';
import 'package:flow/widgets/section_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class EducationExperienceTab extends StatefulWidget {
  const EducationExperienceTab({
    super.key,
    required this.member,
  });

  final Employee member;

  @override
  State<EducationExperienceTab> createState() => _EducationExperienceTabState();
}

class _EducationExperienceTabState extends State<EducationExperienceTab> {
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
              return Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SectionHeader(title: 'Education'),
                  SizedBox(height: 20),
                  if (member.education.isEmpty)
                    Text('No education added yet')
                  else
                    Table(
                      columnWidths: {
                        0: FlexColumnWidth(2),
                        1: FlexColumnWidth(3),
                        2: FlexColumnWidth(2),
                        3: FlexColumnWidth(2),
                        4: FlexColumnWidth(1),
                        5: FlexColumnWidth(1),
                      },
                      border: TableBorder.all(color: Colors.grey[500]!),
                      children: [
                        TableRow(
                          decoration: BoxDecoration(
                            color: Colors.grey[300],
                          ),
                          children: [
                            TableCell(
                              child: Padding(
                                padding: const EdgeInsets.all(15.0),
                                child: Text(
                                  'Degree',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                              ),
                            ),
                            TableCell(
                              child: Padding(
                                padding: const EdgeInsets.all(15.0),
                                child: Text(
                                  textAlign: TextAlign.center,
                                  'Institution',
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                              ),
                            ),
                            TableCell(
                              child: Padding(
                                padding: const EdgeInsets.all(15.0),
                                child: Text(
                                  textAlign: TextAlign.center,
                                  'From',
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                              ),
                            ),
                            TableCell(
                              child: Padding(
                                padding: const EdgeInsets.all(15.0),
                                child: Text(
                                  textAlign: TextAlign.center,
                                  'To',
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                              ),
                            ),
                            TableCell(
                              child: Padding(
                                padding: const EdgeInsets.all(15.0),
                                child: Text(
                                  textAlign: TextAlign.center,
                                  'GPA',
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                              ),
                            ),
                            TableCell(
                              child: Padding(
                                padding: const EdgeInsets.all(15.0),
                                child: Text(
                                  textAlign: TextAlign.center,
                                  'Action',
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                              ),
                            ),
                          ],
                        ),
                        for (final education in member.education)
                          TableRow(
                            children: [
                              TableCell(
                                child: Padding(
                                  padding: const EdgeInsets.all(15.0),
                                  child: Text(education.degree),
                                ),
                              ),
                              TableCell(
                                child: Padding(
                                  padding: const EdgeInsets.all(15.0),
                                  child: Text(education.institution),
                                ),
                              ),
                              TableCell(
                                child: Padding(
                                  padding: const EdgeInsets.all(15.0),
                                  child: Text(
                                      dateTimeToDDMMMMYYYY(education.from)),
                                ),
                              ),
                              TableCell(
                                child: Padding(
                                  padding: const EdgeInsets.all(15.0),
                                  child:
                                      Text(dateTimeToDDMMMMYYYY(education.to)),
                                ),
                              ),
                              TableCell(
                                child: Padding(
                                  padding: const EdgeInsets.all(15.0),
                                  child: Text(education.gpa.toString()),
                                ),
                              ),
                              TableCell(
                                child: Padding(
                                  padding: const EdgeInsets.all(15.0),
                                  child: Row(
                                    children: [
                                      IconButton(
                                        icon: Icon(Icons.edit),
                                        onPressed: () {
                                          showDialog(
                                            context: context,
                                            builder: (context) {
                                              return Dialog(
                                                elevation: 10,
                                                child: EducationUpdater(
                                                  toUpdate: member,
                                                  education: education,
                                                  index: member.education
                                                      .indexOf(education),
                                                ),
                                              );
                                            },
                                          );
                                        },
                                      ),
                                      IconButton(
                                        icon: Icon(Icons.delete),
                                        onPressed: () async {
                                          member.education.removeWhere((e) =>
                                              e.degree == education.degree &&
                                              e.institution ==
                                                  education.institution);
                                          final result = await dataController
                                              .updateEmployee(member);
                                          resultProcessor(
                                              result: result,
                                              successMessage:
                                                  'Education deleted',
                                              context: context);
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                      ],
                    ),
                  SizedBox(height: 10),
                  Row(
                    children: [
                      // Icon buttons to add education
                      IconButton(
                        style: ButtonStyle(
                          foregroundColor: WidgetStatePropertyAll(Colors.white),
                          backgroundColor: WidgetStatePropertyAll(blue5),
                        ),
                        icon: Icon(Icons.add),
                        onPressed: () {
                          showDialog(
                            context: context,
                            builder: (context) {
                              return Dialog(
                                elevation: 10,
                                child: EducationUpdater(toUpdate: member),
                              );
                            },
                          );
                        },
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

class EducationUpdater extends StatefulWidget {
  const EducationUpdater({
    super.key,
    required this.toUpdate,
    this.education,
    this.index,
  });

  final Employee toUpdate;
  final Education? education;
  final int? index;

  @override
  State<EducationUpdater> createState() => _EducationUpdaterState();
}

class _EducationUpdaterState extends State<EducationUpdater> {
  final formKey = GlobalKey<FormState>();
  // Controllers
  final degreeController = TextEditingController();
  final institutionController = TextEditingController();
  final gpaController = TextEditingController();
  DateTime from = DateTime.now();
  DateTime to = DateTime.now();

  @override
  void initState() {
    if (widget.education != null) {
      degreeController.text = widget.education!.degree;
      institutionController.text = widget.education!.institution;
      from = widget.education!.from;
      to = widget.education!.to;
      gpaController.text = widget.education!.gpa.toString();
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: isWideScreen(context) ? 200 : 20.0,
        vertical: isWideScreen(context) ? 100 : 20.0,
      ),
      child: Form(
        key: formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            SectionHeader(title: 'Add Education'),
            const SizedBox(height: 10),
            TextFormField(
              controller: degreeController,
              decoration: InputDecoration(
                labelText: 'Degree',
              ),
              validator: (value) {
                if (value?.isEmpty ?? true) {
                  return 'Please enter a degree';
                }
                return null;
              },
            ),
            const SizedBox(height: 10),
            TextFormField(
              controller: institutionController,
              decoration: InputDecoration(
                labelText: 'Institution',
              ),
              validator: (value) {
                if (value?.isEmpty ?? true) {
                  return 'Please enter an institution';
                }
                return null;
              },
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                TextButton.icon(
                  icon: Icon(Icons.calendar_today),
                  onPressed: () async {
                    final date = await showDatePicker(
                      context: context,
                      initialDate: DateTime.now(),
                      firstDate: DateTime(1900),
                      lastDate: DateTime.now(),
                    );
                    if (date != null) {
                      setState(() {
                        from = date;
                      });
                    }
                  },
                  label: Text(
                    'From: ${dateTimeToDDMMMMYYYY(from)}',
                  ),
                ),
                SizedBox(width: 10),
                TextButton.icon(
                  icon: Icon(Icons.calendar_today),
                  onPressed: () async {
                    final date = await showDatePicker(
                      context: context,
                      initialDate: DateTime.now(),
                      firstDate: DateTime(1900),
                      lastDate: DateTime.now().add(Duration(days: 3000)),
                    );
                    if (date != null) {
                      setState(() {
                        to = date;
                      });
                    }
                  },
                  label: Text(
                    'To: ${dateTimeToDDMMMMYYYY(to)}',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            TextFormField(
              controller: gpaController,
              keyboardType: TextInputType.number,
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
              ],
              decoration: InputDecoration(
                labelText: 'GPA',
              ),
              validator: (value) {
                if (value?.isEmpty ?? true) {
                  return 'Please enter a GPA';
                }
                return null;
              },
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Text('Cancel'),
                ),
                const SizedBox(width: 10),
                LoadingButton(
                  onPressed: () async {
                    if (formKey.currentState!.validate()) {
                      // Add education
                      final education = Education(
                        degree: degreeController.text,
                        institution: institutionController.text,
                        from: from,
                        to: to,
                        gpa: double.parse(gpaController.text),
                      );
                      if (widget.index != null) {
                        widget.toUpdate.education[widget.index!] = education;
                      } else {
                        widget.toUpdate.education.add(education);
                      }
                      final result =
                          await dataController.updateEmployee(widget.toUpdate);
                      resultProcessor(
                          result: result,
                          successMessage: 'Education added',
                          context: context);
                      if (result == 'success') {
                        Navigator.pop(context);
                      }
                    }
                  },
                  child: Text('Save'),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
