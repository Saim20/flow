import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flow/constants/static_data.dart';
import 'package:flow/helpers/result_processor.dart';
import 'package:flow/helpers/styles.dart';
import 'package:flow/models/leave_request.dart';
import 'package:flow/services/auth/auth_controller.dart';
import 'package:flow/services/data/data_controller.dart';
import 'package:flow/widgets/date_time_picker.dart';
import 'package:flow/widgets/loading_button.dart';
import 'package:flutter/material.dart';

class LeaveApplicationView extends StatefulWidget {
  const LeaveApplicationView({super.key});

  static const routeName = '/leave-application-view';

  @override
  State<LeaveApplicationView> createState() => _LeaveApplicationViewState();
}

class _LeaveApplicationViewState extends State<LeaveApplicationView> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  late String _leaveType;
  late DateTime _startDate;
  late DateTime _endDate;

  final TextEditingController _reasonController = TextEditingController();

  Uint8List? _attachment;
  String? _fileName;

  @override
  void initState() {
    _leaveType = leaveTypes[0];
    _startDate = DateTime.now();
    _endDate = DateTime.now().add(const Duration(days: 2));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Leave Application'),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: defaultPadding),
        child: ListView(
          shrinkWrap: true,
          children: [
            Form(
              key: _formKey,
              child: Column(
                children: [
                  DropdownButtonFormField<String>(
                    value: _leaveType,
                    onChanged: (String? value) {
                      setState(() {
                        _leaveType = value!;
                      });
                    },
                    validator: (value) {
                      if (value == null) {
                        return 'Please select a leave type';
                      }
                      return null;
                    },
                    items: leaveTypes
                        .map((String leaveType) => DropdownMenuItem<String>(
                              value: leaveType,
                              child: Text(leaveType),
                            ))
                        .toList(),
                  ),
                  DateTimePicker(
                    label: 'Start Date',
                    date: _startDate,
                    onChanged: (DateTime date) {
                      setState(() {
                        _endDate = date;
                      });
                    },
                  ),
                  DateTimePicker(
                    label: 'End Date',
                    date: _endDate,
                    onChanged: (DateTime date) {
                      setState(() {
                        _endDate = date;
                      });
                    },
                  ),
                  TextFormField(
                    controller: _reasonController,
                    decoration: const InputDecoration(
                      hintText: 'Reason',
                    ),
                  ),
                  _attachment == null
                      ? ListTile(
                          title: const Text('Attachment'),
                          trailing: ElevatedButton(
                            onPressed: () async {
                              // Pick an attachment
                              FilePickerResult? result = await FilePicker
                                  .platform
                                  .pickFiles(type: FileType.any);
                              if (result != null) {
                                setState(() {
                                  _attachment = result.files.single.bytes;
                                  _fileName = result.files.single.name;
                                });
                              }
                            },
                            child: const Text('Select Attachment'),
                          ),
                        )
                      : ListTile(
                          leading: const Icon(Icons.attach_file),
                          title: Text(_fileName!),
                          trailing: ElevatedButton(
                            onPressed: () {
                              setState(() {
                                _attachment = null;
                                _fileName = null;
                              });
                            },
                            child: const Text('Remove Attachment'),
                          ),
                        ),
                  LoadingButton(
                    onPressed: () async {
                      if (_formKey.currentState!.validate()) {
                        // Save the leave application
                        final leaveRequest = LeaveRequest(
                          leaveType: _leaveType,
                          startDate: _startDate,
                          endDate: _endDate,
                          reason: _reasonController.text,
                          employeeId: authController.user!.uid,
                          status: 'Pending',
                          attachmentName: _fileName,
                        );
                        final result = await dataController.addLeaveRequest(
                            leaveRequest, _attachment);

                        resultProcessor(
                          result: result,
                          successMessage: 'Leave Requested',
                          context: context,
                        );

                        if (result == 'success') {
                          Navigator.pop(context);
                        }
                      }
                    },
                    child: const Text('Submit'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
