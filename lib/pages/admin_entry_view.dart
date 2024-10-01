import 'package:flow/data/theme.dart';
import 'package:flow/helpers/styles.dart';
import 'package:flow/pages/attendance_view.dart';
import 'package:flow/pages/leave_application_view.dart';
import 'package:flow/pages/leave_tracker_view.dart';
import 'package:flow/widgets/card_button.dart';
import 'package:flow/widgets/section_header.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AdminEntryView extends StatelessWidget {
  const AdminEntryView({super.key});

  static const routeName = '/admin_entry';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionHeader(title: 'Office Attendance'),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: defaultPadding),
            child: Wrap(
              children: [
                CardButton(
                  onPressed: () {
                    context.push(AttendanceView.routeName);
                  },
                  icon: Icons.exit_to_app,
                  label: 'Attendance',
                  textColor: blue5,
                  iconColor: blue5,
                  backgroundColor: Colors.white,
                ),
                CardButton(
                  onPressed: () {},
                  icon: Icons.list_outlined,
                  label: 'View Data',
                  textColor: blue5,
                  iconColor: blue5,
                  backgroundColor: Colors.white,
                ),
              ],
            ),
          ),
          const SizedBox(
            height: 10,
          ),
          SectionHeader(title: 'Requests'),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: defaultPadding),
            child: Wrap(
              children: [
                CardButton(
                  onPressed: () {
                    // Go to Leave Application
                    context.push(LeaveTrackerView.routeName);
                  },
                  icon: Icons.calendar_today,
                  label: 'Leave',
                  textColor: blue5,
                  iconColor: blue5,
                  backgroundColor: Colors.white,
                ),
                CardButton(
                  onPressed: () {},
                  icon: Icons.thumb_up,
                  label: 'Feedback',
                  textColor: blue5,
                  iconColor: blue5,
                  backgroundColor: Colors.white,
                ),
                CardButton(
                  onPressed: () {},
                  icon: Icons.supervised_user_circle,
                  label: 'Complaint',
                  textColor: blue5,
                  iconColor: blue5,
                  backgroundColor: Colors.white,
                ),
                CardButton(
                  onPressed: () {},
                  icon: Icons.file_copy,
                  label: 'Requisition',
                  textColor: blue5,
                  iconColor: blue5,
                  backgroundColor: Colors.white,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
