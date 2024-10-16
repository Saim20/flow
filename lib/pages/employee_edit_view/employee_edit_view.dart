import 'package:flow/constants/theme.dart';
import 'package:flow/helpers/responsiveness.dart';
import 'package:flow/helpers/styles.dart';
import 'package:flow/models/member.dart';
import 'package:flow/pages/employee_edit_view/basic_information_tab.dart';
import 'package:flow/pages/employee_edit_view/education_experience_tab.dart';
import 'package:flow/pages/employee_edit_view/personal_information_tab.dart';
import 'package:flow/widgets/custom_tab.dart';
import 'package:flutter/material.dart';

class EmployeeEditView extends StatefulWidget {
  const EmployeeEditView({
    super.key,
    required this.member,
  });

  static const routeName = '/tables/employee-edit';
  final Member member;

  @override
  State<EmployeeEditView> createState() => _EmployeeEditViewState();
}

class _EmployeeEditViewState extends State<EmployeeEditView> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 5,
      child: Scaffold(
        body: Column(
          children: [
            Container(
              margin:
                  EdgeInsets.symmetric(horizontal: screenWidth(context) * .05),
              decoration: BoxDecoration(
                color: Colors.grey[300],
                boxShadow: null,
                borderRadius: BorderRadius.circular(10),
              ),
              child: TabBar(
                indicatorColor: Colors.transparent,
                labelStyle:
                    const TextStyle(fontWeight: FontWeight.bold, color: blue6),
                unselectedLabelStyle: const TextStyle(
                  color: blue6,
                ),
                splashBorderRadius: BorderRadius.circular(10),
                dividerHeight: 0,
                indicatorSize: TabBarIndicatorSize.tab,
                labelPadding: EdgeInsets.zero,
                tabs: [
                  CustomTab(
                    text: 'Basic Information',
                    hasDivider: true,
                  ),
                  CustomTab(
                    text: 'Personal Information',
                    hasDivider: true,
                  ),
                  CustomTab(
                    text: 'Education & Experience',
                    hasDivider: true,
                  ),
                  CustomTab(
                    text: 'Performance Evaluation',
                    hasDivider: true,
                  ),
                  CustomTab(
                    text: 'Key Performance Indicators',
                    hasDivider: false,
                  ),
                ],
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: defaultPadding, vertical: defaultPadding10),
                child: TabBarView(
                  children: [
                    BasicInformationTab(member: widget.member),
                    PersonalInformationTab(member: widget.member),
                    EducationExperienceTab(member: widget.member),
                    Text('4'),
                    Text('5'),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
