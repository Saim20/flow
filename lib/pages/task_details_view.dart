import 'package:flow/helpers/result_processor.dart';
import 'package:flow/services/auth_controller.dart';
import 'package:flow/services/data_controller.dart';
import 'package:flow/widgets/comment_card.dart';
import 'package:flutter/material.dart';
import 'package:flow/helpers/date_time_helpers.dart';
import 'package:flow/helpers/styles.dart';
import 'package:flow/models/comment.dart';
import 'package:flow/models/member.dart';
import 'package:flow/models/task.dart';
import 'package:flow/data/theme.dart';

enum Status { notStarted, inProgress, completed }

class TaskDetailsView extends StatefulWidget {
  const TaskDetailsView({
    super.key,
    required this.task,
  });

  final Task task;

  static const String routeName = '/task_details';

  @override
  State<TaskDetailsView> createState() => _TaskDetailsViewState();
}

class _TaskDetailsViewState extends State<TaskDetailsView> {
  TextEditingController commentController = TextEditingController();

  GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text('Task Details'),
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: defaultPadding),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        widget.task.name,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                        ),
                      ),
                      Row(
                        children: [
                          const Text(
                            'Status: ',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 20,
                            ),
                          ),
                          //red circle
                          Container(
                            width: 20,
                            height: 20,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: widget.task.completed
                                  ? Colors.green
                                  : Colors.red,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                TaskDetailsCard(
                  task: widget.task,
                ),
                const SizedBox(height: 10),
                Card(
                  color: blue1,
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        children: [
                          TextFormField(
                            controller: commentController,
                            maxLines: 3,
                            decoration: InputDecoration(
                              hintText: 'Add a comment',
                              fillColor: Colors.white,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(20),
                                borderSide: BorderSide.none,
                              ),
                              suffixIcon: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: IconButton(
                                  icon: const Icon(Icons.send),
                                  onPressed: () async {
                                    if (_formKey.currentState!.validate()) {
                                      Comment comment = Comment(
                                        commenter: Member(
                                          id: authController.user!.uid,
                                          name: authController.user!.fullname,
                                          email: authController.user!.email,
                                        ),
                                        comment: commentController.text,
                                        time: DateTime.now(),
                                        taskId: widget.task.id!,
                                      );
                                      String result =
                                          await dataController.uploadComment(
                                        comment,
                                      );
                                      resultProcessor(
                                        result: result,
                                        successMessage: 'Comment posted',
                                        context: context,
                                      );
                                      commentController.clear();
                                    }
                                  },
                                ),
                              ),
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter a comment';
                              }
                              return null;
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                FutureBuilder(
                  future: dataController.getTaskComments(widget.task),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    if (snapshot.hasError) {
                      return const Center(child: Text('An error occurred'));
                    }
                    List<Comment> comments = snapshot.data as List<Comment>;
                    return Column(
                      children: comments
                          .map((comment) => CommentCard(comment: comment))
                          .toList(),
                    );
                  },
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ));
  }
}

class TaskDetailsCard extends StatelessWidget {
  const TaskDetailsCard({super.key, required this.task});

  final Task task;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: blue1,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Text(
                  'Deadline: ',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  dateTimeToFormattedString(task.deadline),
                ),
              ],
            ),
            const SizedBox(width: 20),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Text(
                      'Status: ',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      task.completed ? 'Completed' : 'Not Completed',
                      style: TextStyle(
                          color: task.completed
                              ? Colors.green.shade200
                              : Colors.red.shade200),
                    ),
                  ],
                ),
              ],
            ),
            const Text(
              'Assigned: ',
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(
              height: 50,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: task.assignees
                    .map(
                      (user) => UserHandle(member: user),
                    )
                    .toList(),
              ),
            ),
            Container(
              height: 200,
              width: double.infinity,
              margin: const EdgeInsets.only(top: 10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                color: Theme.of(context).cardColor,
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

// class TaskViewButtons extends StatelessWidget {
//   const TaskViewButtons({
//     super.key,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.all(10),
//       child: SizedBox(
//         width: 115,
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             ElevatedButton(
//               onPressed: () {
//                 showDialog(
//                     context: context,
//                     builder: (BuildContext context) {
//                       return const Center(child: UpdateStatusCard());
//                     });
//               },
//               style: customElevatedButtonStyle.copyWith(
//                 minimumSize: const WidgetStatePropertyAll(Size.fromHeight(60)),
//                 backgroundColor: WidgetStatePropertyAll(
//                   Colors.grey.shade800,
//                 ),
//                 foregroundColor: const WidgetStatePropertyAll(Colors.white),
//               ),
//               child: const Text(
//                 "Update Status",
//                 textAlign: TextAlign.center,
//               ),
//             ),
//             const SizedBox(height: 10),
//             ElevatedButton(
//               onPressed: () {
//                 showDialog(
//                     context: context,
//                     builder: (BuildContext context) {
//                       return const Center(child: RaiseIssueCard());
//                     });
//               },
//               style: customElevatedButtonStyle.copyWith(
//                 minimumSize: const WidgetStatePropertyAll(Size.fromHeight(60)),
//                 backgroundColor: WidgetStatePropertyAll(
//                   Colors.grey.shade600,
//                 ),
//                 foregroundColor: const WidgetStatePropertyAll(Colors.white),
//               ),
//               child: const Text(
//                 "Raise Issue",
//                 textAlign: TextAlign.center,
//               ),
//             ),
//             const SizedBox(height: 10),
//             ElevatedButton(
//               onPressed: () {
//                 //TODO add comment page
//               },
//               style: customElevatedButtonStyle.copyWith(
//                 minimumSize: const WidgetStatePropertyAll(Size.fromHeight(60)),
//                 backgroundColor: WidgetStatePropertyAll(
//                   Colors.grey.shade400,
//                 ),
//                 foregroundColor: const WidgetStatePropertyAll(Colors.white),
//               ),
//               child: const Text(
//                 "Comment",
//                 textAlign: TextAlign.center,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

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
      padding: const EdgeInsets.all(4),
      child: Chip(
        label: Text(member.name),
        color: WidgetStatePropertyAll(Theme.of(context).colorScheme.secondary),
        labelStyle: TextStyle(
          color: Theme.of(context).colorScheme.onSecondary,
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
                  style: defaultElevatedButtonStyle,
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
                    style: defaultElevatedButtonStyle,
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
