import 'package:flow/data/theme.dart';
import 'package:flow/helpers/date_time_helpers.dart';
import 'package:flow/helpers/styles.dart';
import 'package:flow/pages/leave_application_details_view.dart';
import 'package:flow/pages/leave_application_view.dart';
import 'package:flow/services/data_controller.dart';
import 'package:flow/widgets/card_button.dart';
import 'package:flow/widgets/section_header.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class LeaveTrackerView extends StatelessWidget {
  const LeaveTrackerView({super.key});

  static const routeName = '/leave-tracker';

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: defaultPadding),
      child: ListView(
        children: [
          Row(
            children: [
              CardButton(
                textColor: Colors.white,
                iconColor: Colors.white,
                backgroundColor: vibrantBlue,
                onPressed: () {
                  // Go to Leave Application
                  context.push(LeaveApplicationView.routeName);
                },
                icon: Icons.pending_actions,
                label: 'Request Leave',
              ),
            ],
          ),
          const SizedBox(height: 20),
          // ElevatedButton(
          //   onPressed: () {
          //     // Go to Leave Application
          //     context.push(LeaveApplicationView.routeName);
          //   },
          //   child: const Text('Request Leave'),
          // ),
          // Leave Requests
          const SectionHeader(title: 'Leave Requests'),
          const SizedBox(height: 10),
          FutureBuilder(
            future: dataController.getLeaveRequests(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }
              if (snapshot.hasError) {
                return Center(child: Text('Error: ${snapshot.error}'));
              }
              if (snapshot.hasData) {
                final leaveRequests = snapshot.data;
                if (leaveRequests == null || leaveRequests.isEmpty) {
                  return const Center(child: Text('No Leave Requests'));
                }
                return ListView.builder(
                  shrinkWrap: true,
                  itemCount: leaveRequests.length,
                  itemBuilder: (context, index) {
                    final employee = dataController
                        .getMember(leaveRequests[index].employeeId);
                    final leaveRequest = leaveRequests[index];
                    return ListTile(
                      onTap: () {
                        // Go to Leave Request Details
                        context.push(
                          LeaveApplicationDetailsView.routeName,
                          extra: leaveRequest,
                        );
                      },
                      leading: Icon(
                        leaveRequest.status == 'Pending'
                            ? Icons.pending_actions
                            : Icons.done,
                      ),
                      title:
                          Text('${employee!.name} - ${leaveRequest.leaveType}'),
                      subtitle: Text(
                          '${dateTimeToDDMMMMYYYY(leaveRequest.startDate)} - ${dateTimeToDDMMMMYYYY(leaveRequest.endDate)}'),
                      trailing: Text(
                        leaveRequest.status,
                        style: TextStyle(
                          color: leaveRequest.status == 'Pending'
                              ? Colors.orange
                              : leaveRequest.status == 'Rejected'
                                  ? Colors.red
                                  : Colors.green,
                          fontWeight: FontWeight.bold,
                          fontSize: 25,
                        ),
                      ),
                    );
                  },
                );
              }
              return const SizedBox();
            },
          )
        ],
      ),
    );
  }
}
