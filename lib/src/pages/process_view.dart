import 'package:flutter/material.dart';
import 'package:third_eye/src/helpers/styles.dart';
import 'package:third_eye/src/models/process.dart';
import 'package:third_eye/src/theme.dart';

class ProcessView extends StatefulWidget {
  const ProcessView({super.key});

  @override
  State<ProcessView> createState() => _ProcessViewState();
}

class _ProcessViewState extends State<ProcessView> {
  String processName = '';
  String selectedProjectStage = 'Stage 1'; // Default selected stage

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        padding: EdgeInsets.symmetric(horizontal: defaultPadding30),
        children: [
          Row(
            children: [
              Text(
                'Process Name:',
                style: blueHeadingStyle,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: TextField(
                  onChanged: (value) {
                    setState(() {
                      processName = value;
                    });
                  },
                  decoration: const InputDecoration(
                    hintText: 'Enter process name',
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Text('Project Stage:', style: blueHeadingStyle),
              const SizedBox(width: 10),
              DropdownButton<String>(
                value: selectedProjectStage,
                onChanged: (value) {
                  setState(() {
                    selectedProjectStage = value!;
                  });
                },
                items: ['Stage 1', 'Stage 2', 'Stage 3', 'Stage 4']
                    .map<DropdownMenuItem<String>>((String stage) {
                  return DropdownMenuItem<String>(
                    value: stage,
                    child: Text(stage),
                  );
                }).toList(),
              ),
            ],
          ),
          const SizedBox(height: 20),
          ProjectFormCard(),
        ],
      ),
    );
  }
}

class ProjectFormCard extends StatefulWidget {
  const ProjectFormCard({super.key});

  @override
  State<ProjectFormCard> createState() => _ProjectFormCardState();
}

class _ProjectFormCardState extends State<ProjectFormCard> {
  String selectedProject = 'Project 1';
  String selectedDepartment = 'Department 1';
  String selectedPriority = 'Priority 1';
  DateTime? deadline;
  @override
  Widget build(BuildContext context) {
    return Card(
      color: textFieldColor,
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text('Company Name:', style: boldTextStyle),
                const SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    decoration: const InputDecoration(
                      hintText: 'Enter company name',
                    ),
                  ),
                ),
              ],
            ),
            //const SizedBox(height: 10),
            Wrap(
              runAlignment: WrapAlignment.spaceBetween,
              alignment: WrapAlignment.spaceBetween,
              spacing: 10,
              children: [
                //project
                SizedBox(
                  width: 300,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Project:', style: boldTextStyle),
                      const SizedBox(width: 10),
                      SizedBox(
                        width: 180,
                        child: DropdownButton<String>(
                          isExpanded: true,
                          value: selectedProject,
                          onChanged: (value) {
                            setState(() {
                              selectedProject = value!;
                            });
                          },
                          items: [
                            'Project 1',
                            'Project 2',
                            'Project 3',
                            'Project 4'
                          ].map<DropdownMenuItem<String>>((String project) {
                            return DropdownMenuItem<String>(
                              value: project,
                              child: Text(project),
                            );
                          }).toList(),
                        ),
                      ),
                    ],
                  ),
                ),

                //department
                SizedBox(
                  width: 300,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Department:', style: boldTextStyle),
                      const SizedBox(width: 10),
                      SizedBox(
                        width: 180,
                        child: DropdownButton<String>(
                          isExpanded: true,
                          value: selectedDepartment,
                          onChanged: (value) {
                            setState(() {
                              selectedDepartment = value!;
                            });
                          },
                          items: [
                            'Department 1',
                            'Department 2',
                            'Department 3',
                            'Department 4'
                          ].map<DropdownMenuItem<String>>((String department) {
                            return DropdownMenuItem<String>(
                              value: department,
                              child: Text(department),
                            );
                          }).toList(),
                        ),
                      ),
                    ],
                  ),
                ),
                //priority
                SizedBox(
                  width: 300,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Priority:', style: boldTextStyle),
                      const SizedBox(width: 10),
                      SizedBox(
                        width: 180,
                        child: DropdownButton<String>(
                          borderRadius: BorderRadius.circular(10),
                          isExpanded: true,
                          value: selectedPriority,
                          onChanged: (value) {
                            setState(() {
                              selectedPriority = value!;
                            });
                          },
                          items: [
                            'Priority 1',
                            'Priority 2',
                            'Priority 3',
                            'Priority 4'
                          ].map<DropdownMenuItem<String>>((String priority) {
                            return DropdownMenuItem<String>(
                              value: priority,
                              child: Text(priority),
                            );
                          }).toList(),
                        ),
                      ),
                    ],
                  ),
                ),

                //deadline
                SizedBox(
                    width: 300,
                    child: Row(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Deadline:', style: boldTextStyle),
                          const SizedBox(width: 10),
                          SizedBox(
                            width: 180,
                            child: TextField(
                              decoration: const InputDecoration(
                                hintText: 'Enter deadline',
                              ),
                            ),
                          ),
                        ]))
              ],
            ),
            const SizedBox(height: 10),
            Row(children: [
              Text('Assignees:', style: boldTextStyle),
              const SizedBox(width: 10),
              ElevatedButton.icon(
                  onPressed: () {}, icon: Icon(Icons.add), label: Text('Add')),
            ]),
            const SizedBox(height: 10),
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: Colors.black, // specify the color of the stroke
                  width: 2.0, // specify the width of the stroke
                ),
              ),
              child: SizedBox(
                height: 200,
                child: Padding(
                  padding: EdgeInsets.all(10),
                  child: Text('Some random text here .. . .'),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
