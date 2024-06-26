import 'package:flutter/material.dart';
import 'package:third_eye/src/helpers/date_time_helpers.dart';
import 'package:third_eye/src/helpers/styles.dart';
import 'package:third_eye/src/models/comment.dart';
import 'package:third_eye/src/models/member.dart';
import 'package:third_eye/src/models/task.dart';
import 'package:third_eye/src/pages/setter/task/task_details_card.dart';
import 'package:third_eye/src/theme.dart';

enum Status { notStarted, inProgress, completed }

class TaskView extends StatelessWidget {
  const TaskView({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40),
      child: Column(
        children: [
          ProjectSchedulerCard(
            taskName: "Insert Task Name",
            projectName: "Third-Eye Product Launch",
            dept: "Marketing",
            date: DateTime(2024, 6, 11),
            status: "Not Started",
            priority: 1,
            assignedUsers: const [
              "Ashraful Islam",
              "Zarif Alam",
              "Rashid Hossain",
              "Alamin Kabir",
              "Shariful Islam"
            ],
          ),
          ProjectSchedulerCard(
            taskName: "Insert Task Name",
            projectName: "Business Development",
            dept: "Sales",
            date: DateTime(2024, 1, 1),
            status: "Not Started",
            priority: 2,
            assignedUsers: const [
              "Rashid Hossain",
              "Alamin Kabir",
              "Shariful Islam"
            ],
          ),
          ProjectSchedulerCard(
            taskName: "Insert Task Name",
            projectName: "Analytics Integration",
            dept: "Accounting",
            date: DateTime(2024, 11, 1),
            status: "Not Started",
            priority: 3,
            assignedUsers: const [
              "Zarif Alam",
              "Rashid Hossain",
              "Alamin Kabir"
            ],
          ),
        ],
      ),
    );
  }
}

class TaskViewPage extends StatelessWidget {
  const TaskViewPage({
    super.key,
    required this.task,
  });

  final Task task;

  static const String routeName = '/scheduler';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Padding(
      padding: const EdgeInsets.fromLTRB(40, 30, 30, 10),
      child: Row(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(children: [
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Task 1', //TODO eta kemne nibe jani na
                            style: TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 20)),
                        Row(
                          children: [
                            const Text('Status: ',
                                style: TextStyle(
                                    fontWeight: FontWeight.bold, fontSize: 20)),
                            //red circle
                            Container(
                              width: 20,
                              height: 20,
                              decoration: const BoxDecoration(
                                  shape: BoxShape.circle, color: Colors.red),
                            ),
                          ],
                        ),
                      ]),
                ),
                ProjectDetailsCard(
                  task: task,
                ),
                const SizedBox(height: 20),
                CommentCard(
                  comment: Comment(
                    commenter: Member(
                        name: 'Ashraful Islam',
                        email: 'saim.29@outlook.com',
                        id: ''),
                    comment: 'This is a comment',
                    time: DateTime.now(),
                    taskId: '',
                    projectId: '',
                  ),
                ),
              ]),
            ),
          ),
          const TaskViewButtons()
        ],
      ),
    ));
  }
}

class CommentCard extends StatelessWidget {
  const CommentCard({super.key, required this.comment});
  final Comment comment;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color.fromARGB(255, 217, 217, 217),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(children: [
              UserHandle(member: comment.commenter),
              const SizedBox(width: 10),
              Text(dateTimeToFormattedString(comment.time)),
            ]),
            const SizedBox(height: 10),
            Container(
              height: 100,
              width: double.infinity,
              margin: const EdgeInsets.only(top: 10),
              decoration: BoxDecoration(
                border: Border.all(
                    color: Colors.grey.shade800,
                    width: 2,
                    style: BorderStyle.solid),
                borderRadius: BorderRadius.circular(15),
              ), //a rounded rectangle border only
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: SingleChildScrollView(
                  child: Text(
                    comment.comment,
                    textAlign: TextAlign.left,
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}

class ProjectDetailsCard extends StatelessWidget {
  const ProjectDetailsCard({super.key, required this.task});

  final Task task;

  @override
  Widget build(BuildContext context) {
    TextStyle sectionTextStyle = const TextStyle(fontWeight: FontWeight.bold);
    return Card(
      color: const Color.fromARGB(255, 227, 243, 255),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  'Task: ',
                  style: sectionTextStyle,
                ),
                Text(task.name),
                Expanded(child: Container()),
                PriorityIndicator(priority: task.priority.index)
              ],
            ),
            Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          'Deadline: ',
                          style: sectionTextStyle,
                        ),
                        Text(
                          dateTimeToFormattedString(task.deadline),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(width: 20),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          'Status: ',
                          style: sectionTextStyle,
                        ),
                        Text(
                          task.completed ? 'Completed' : 'Not Completed',
                          style: TextStyle(
                              color: task.completed
                                  ? Colors.green
                                  : Colors.red.shade800),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Assigned: ',
                  style: sectionTextStyle,
                ),
                Expanded(
                  child: Wrap(
                    direction: Axis.horizontal,
                    children: task.assignees
                        .map(
                          (user) => UserHandle(member: user),
                        )
                        .toList(),
                  ),
                ),
              ],
            ),
            Container(
              height: 200,
              width: double.infinity,
              margin: const EdgeInsets.only(top: 10),
              decoration: BoxDecoration(
                border: Border.all(
                    color: Colors.grey.shade800,
                    width: 2,
                    style: BorderStyle.solid),
                borderRadius: BorderRadius.circular(15),
              ), //a rounded rectangle border only
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: SingleChildScrollView(
                  child: Text(
                    task.description,
                    textAlign: TextAlign.left,
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}

class TaskViewButtons extends StatelessWidget {
  const TaskViewButtons({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: SizedBox(
        width: 115,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          mainAxisSize: MainAxisSize.min,
          children: [
            ElevatedButton(
              onPressed: () {
                showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      return const Center(child: UpdateStatusCard());
                    });
              },
              style: customElevatedButtonTheme.copyWith(
                minimumSize:
                    const WidgetStatePropertyAll(Size.fromHeight(60)),
                backgroundColor: WidgetStatePropertyAll(
                  Colors.grey.shade800,
                ),
                foregroundColor: const WidgetStatePropertyAll(Colors.white),
              ),
              child: const Text(
                "Update Status",
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      return const Center(child: RaiseIssueCard());
                    });
              },
              style: customElevatedButtonTheme.copyWith(
                minimumSize:
                    const WidgetStatePropertyAll(Size.fromHeight(60)),
                backgroundColor: WidgetStatePropertyAll(
                  Colors.grey.shade600,
                ),
                foregroundColor: const WidgetStatePropertyAll(Colors.white),
              ),
              child: const Text(
                "Raise Issue",
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                //TODO add comment page
              },
              style: customElevatedButtonTheme.copyWith(
                minimumSize:
                    const WidgetStatePropertyAll(Size.fromHeight(60)),
                backgroundColor: WidgetStatePropertyAll(
                  Colors.grey.shade400,
                ),
                foregroundColor: const WidgetStatePropertyAll(Colors.white),
              ),
              child: const Text(
                "Comment",
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class PriorityIndicator extends StatelessWidget {
  const PriorityIndicator({super.key, required this.priority});
  final int priority;
  @override
  Widget build(BuildContext context) {
    return //circular indicator with text
        Container(
      width: 20,
      height: 20,
      decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: //if priority is 1, color is red, if priority is 2, color is yellow, if priority is more than 2, color is green
              priority > 2
                  ? Colors.green
                  : priority == 1
                      ? Colors.red
                      : Colors.yellow.shade700),
      child: Center(
          child: Text(
        priority.toString(),
        style: const TextStyle(color: Colors.white),
      )),
    );
  }
}

class UserHandle extends StatelessWidget {
  const UserHandle({super.key, required this.member});
  final Member member;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: ElevatedButton(
        onPressed: () {
          //TODO: go to user profile
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white,
          minimumSize: const Size(0, 0),
        ), //TODO make button style
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.person,
              color: Colors.blue.shade200,
            ),
            const SizedBox(width: 5),
            Text(
              member.name,
              style: TextStyle(color: textColor),
            ),
          ],
        ),
      ),
    );
  }
}

class RaiseIssueCard extends StatelessWidget {
  const RaiseIssueCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: gradientColors),
        borderRadius: BorderRadius.circular(20),
      ),
      width: 300,
      height: 300,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text("Raise Issue!",
                  style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white)),
              const SizedBox(height: 20),
              const Text(
                  "Let your team and manager know that you are facing problem with the task.",
                  style: TextStyle(fontSize: 18, color: Colors.white)),
              const SizedBox(height: 20),
              ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: const Text("Submit"))
            ],
          ),
        ),
      ),
    );
  }
}

class UpdateStatusCard extends StatefulWidget {
  const UpdateStatusCard({super.key});

  @override
  State<UpdateStatusCard> createState() => _UpdateStatusCardState();
}

class _UpdateStatusCardState extends State<UpdateStatusCard> {
  int? _selectedValue = 0;
  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: gradientColors),
          borderRadius: BorderRadius.circular(20),
        ),
        width: 300,
        height: 500,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text("Update Status",
                    style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white)),
                const SizedBox(height: 20),
                RadioListTile<int>(
                  value: 0,
                  groupValue: _selectedValue,
                  onChanged: (int? value) {
                    setState(() {
                      _selectedValue = value;
                    });
                  },
                  title: const Text(
                    'Not started yet',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
                RadioListTile<int>(
                  value: 1,
                  groupValue: _selectedValue,
                  onChanged: (int? value) {
                    setState(() {
                      _selectedValue = value;
                    });
                  },
                  title: const Text(
                    'Approx. 25%',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
                RadioListTile<int>(
                  value: 2,
                  groupValue: _selectedValue,
                  onChanged: (int? value) {
                    setState(() {
                      _selectedValue = value;
                    });
                  },
                  title: const Text(
                    'Approx. 50%',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
                RadioListTile<int>(
                  value: 3,
                  groupValue: _selectedValue,
                  onChanged: (int? value) {
                    setState(() {
                      _selectedValue = value;
                    });
                  },
                  title: const Text(
                    'Approx. 75%',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
                RadioListTile<int>(
                  value: 4,
                  groupValue: _selectedValue,
                  onChanged: (int? value) {
                    setState(() {
                      _selectedValue = value;
                    });
                  },
                  title: const Text(
                    'Done',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: const Text("Submit"))
              ],
            ),
          ),
        ),
      ),
    );
  }
}
