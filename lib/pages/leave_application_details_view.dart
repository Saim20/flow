import 'package:flow/helpers/date_time_helpers.dart';
import 'package:flow/helpers/result_processor.dart';
import 'package:flow/helpers/styles.dart';
import 'package:flow/models/leave_request.dart';
import 'package:flow/services/data/data_controller.dart';
import 'package:flow/widgets/loading_button.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class LeaveApplicationDetailsView extends StatefulWidget {
  const LeaveApplicationDetailsView({
    super.key,
    required this.leaveRequest,
  });

  final LeaveRequest leaveRequest;

  static const routeName = '/leave-application-details';

  @override
  State<LeaveApplicationDetailsView> createState() =>
      _LeaveApplicationDetailsViewState();
}

class _LeaveApplicationDetailsViewState
    extends State<LeaveApplicationDetailsView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Leave Application Details'),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: defaultPadding),
        child: ListView(
          shrinkWrap: true,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Text(
                          'Employee: ',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          dataController
                              .getEmployee(widget.leaveRequest.employeeId)!
                              .name,
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        const Text(
                          'Leave Type: ',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(widget.leaveRequest.leaveType),
                      ],
                    ),
                    Row(
                      children: [
                        const Text(
                          'Start Date: ',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(dateTimeToDDMMMMYYYY(
                            widget.leaveRequest.startDate)),
                      ],
                    ),
                    Row(
                      children: [
                        const Text(
                          'End Date: ',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(dateTimeToDDMMMMYYYY(widget.leaveRequest.endDate)),
                      ],
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.only(right: 20),
                  child: Text(
                    widget.leaveRequest.status,
                    style: TextStyle(
                        color: widget.leaveRequest.status == 'Pending'
                            ? Colors.orange
                            : widget.leaveRequest.status == 'Rejected'
                                ? Colors.red
                                : Colors.green,
                        fontWeight: FontWeight.bold,
                        fontSize: 25),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                const Text(
                  'Reason: ',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(widget.leaveRequest.reason.isEmpty
                    ? 'N/A'
                    : widget.leaveRequest.reason),
              ],
            ),
            const SizedBox(height: 20),
            if (widget.leaveRequest.attachmentUrl != null)
              const Text(
                'Attachment: ',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
            const SizedBox(height: 10),
            if (widget.leaveRequest.attachmentUrl != null)
              Row(
                children: [
                  TextButton.icon(
                    onPressed: () {
                      // Open attachment
                      launchUrl(Uri.parse(widget.leaveRequest.attachmentUrl!));
                    },
                    label: Text(widget.leaveRequest.attachmentName!),
                    icon: const Icon(Icons.attachment),
                  ),
                ],
              ),
            if (widget.leaveRequest.attachmentUrl != null)
              const SizedBox(height: 20),
            if (widget.leaveRequest.status == 'Pending')
              Row(
                children: [
                  Expanded(
                    child: LoadingButton(
                      onPressed: () async {
                        // Reject Leave
                        final result = await dataController
                            .rejectLeaveRequest(widget.leaveRequest);
                        if (result == 'success') {
                          setState(() {
                            widget.leaveRequest.status = 'Rejected';
                          });
                        }
                        resultProcessor(
                          result: result,
                          successMessage: 'Leave rejected',
                          context: context,
                        );
                      },
                      style: const ButtonStyle(
                        backgroundColor: WidgetStatePropertyAll(Colors.red),
                        foregroundColor: WidgetStatePropertyAll(Colors.white),
                        minimumSize:
                            WidgetStatePropertyAll(Size.fromHeight(60)),
                      ),
                      child: const Text('Reject'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: LoadingButton(
                      onPressed: () async {
                        // Approve Leave
                        final result = await dataController
                            .approveLeaveRequest(widget.leaveRequest);
                        if (result == 'success') {
                          setState(() {
                            widget.leaveRequest.status = 'Approved';
                          });
                        }
                        resultProcessor(
                          result: result,
                          successMessage: 'Leave approved',
                          context: context,
                        );
                      },
                      style: const ButtonStyle(
                        backgroundColor: WidgetStatePropertyAll(Colors.green),
                        foregroundColor: WidgetStatePropertyAll(Colors.white),
                        minimumSize:
                            WidgetStatePropertyAll(Size.fromHeight(60)),
                      ),
                      child: const Text('Approve'),
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
