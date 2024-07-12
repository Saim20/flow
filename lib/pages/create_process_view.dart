// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:third_eye/controllers/data_controller.dart';
import 'package:third_eye/helpers/colors.dart';
import 'package:third_eye/helpers/styles.dart';
import 'package:third_eye/models/process.dart';
import 'package:third_eye/theme.dart';
import 'package:third_eye/widgets/loading_button.dart';

class CreateProcessView extends StatefulWidget {
  const CreateProcessView({super.key});

  static const routeName = '/create_process';

  @override
  State<CreateProcessView> createState() => _CreateProcessViewState();
}

class _CreateProcessViewState extends State<CreateProcessView> {
  final TextEditingController nameController = TextEditingController();
  final List<TextEditingController> stageNameControllers = [];
  final List<Color> stageColors = [];

  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  List<Color> selectColorFrom = [
    Colors.blue,
    Colors.red,
    Colors.green,
    Colors.yellow,
    Colors.purple,
    Colors.orange,
    Colors.pink,
    Colors.teal,
    Colors.brown,
    Colors.grey,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Form(
        key: formKey,
        child: ListView(
          padding: EdgeInsets.symmetric(horizontal: defaultPadding30),
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Process Name:',
                  style: blueHeadingStyle,
                ),
                const SizedBox(width: 10),
                TextFormField(
                  controller: nameController,
                  keyboardType: TextInputType.text,
                  decoration: const InputDecoration(
                    hintText: 'Enter process name',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Text('Stages:', style: blueHeadingStyle),
                const SizedBox(width: 10),
                ElevatedButton.icon(
                    onPressed: () {
                      // Add controllers
                      setState(() {
                        stageNameControllers.add(TextEditingController());
                        stageColors.add(Colors.blue);
                      });
                    },
                    icon: const Icon(Icons.add),
                    label: const Text('Add')),
              ],
            ),
            const SizedBox(height: 10),
            SizedBox(
              height: 230,
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: stageNameControllers.length,
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  return SizedBox(
                    width: 300,
                    child: Card(
                      color: textFieldColor,
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Stage ${index + 1}:', style: boldTextStyle),
                            const SizedBox(width: 10),
                            TextFormField(
                              controller: stageNameControllers[index],
                              keyboardType: TextInputType.text,
                              validator: (value) {
                                if (value!.isEmpty) {
                                  return 'Please enter stage name';
                                }
                                return null;
                              },
                              decoration: const InputDecoration(
                                hintText: 'Enter stage name',
                              ),
                            ),
                            const SizedBox(height: 10),
                            Text('Color:', style: boldTextStyle),
                            const SizedBox(width: 20),
                            // Pick color
                            DropdownButtonFormField(
                              value: stageColors[index],
                              decoration: const InputDecoration(
                                border: OutlineInputBorder(
                                  borderSide: BorderSide.none,
                                ),
                              ),
                              items: selectColorFrom.map((color) {
                                return DropdownMenuItem(
                                  value: color,
                                  child: Row(
                                    children: [
                                      Container(
                                        width: 20,
                                        height: 20,
                                        color: color,
                                      ),
                                      const SizedBox(
                                        width: 10,
                                      ),
                                      Text(colorName(color)),
                                    ],
                                  ),
                                );
                              }).toList(),
                              onChanged: (color) {
                                setState(() {
                                  stageColors[index] = color as Color;
                                });
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 20),
            LoadingButton(
              style: defaultBlueElevatedButtonStyle,
              onPressed: () async {
                if (formKey.currentState!.validate()) {
                  // Create Stages
                  List<Stage> stages = [];
                  for (var i = 0; i < stageNameControllers.length; i++) {
                    stages.add(Stage(
                      name: stageNameControllers[i].text,
                      color: stageColors[i],
                    ));
                  }
                  // Save process
                  Process process = Process(
                    name: nameController.text,
                    stages: stages,
                  );
                  String result = await dataController.uploadProcess(process);
                  if (result == 'failed') {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Failed to create process'),
                      ),
                    );
                  } else {
                    process.id = result;
                    dataController.addProcess(result,process);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Process created successfully'),
                      ),
                    );
                    context.pop();
                  }
                }
              },
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );
  }
}

// class ProjectFormCard extends StatefulWidget {
//   const ProjectFormCard({super.key});

//   @override
//   State<ProjectFormCard> createState() => _ProjectFormCardState();
// }

// class _ProjectFormCardState extends State<ProjectFormCard> {
//   String selectedProject = 'Project 1';
//   String selectedDepartment = 'Department 1';
//   String selectedPriority = 'Priority 1';
//   DateTime? deadline;
//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       color: textFieldColor,
//       child: Padding(
//         padding: const EdgeInsets.all(20),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             //const SizedBox(height: 10),
//             Text('Department:', style: boldTextStyle),
//             const SizedBox(width: 10),
//             SizedBox(
//               width: 180,
//               child: DropdownButton<String>(
//                 isExpanded: true,
//                 value: selectedDepartment,
//                 onChanged: (value) {
//                   setState(() {
//                     selectedDepartment = value!;
//                   });
//                 },
//                 items: [
//                   'Department 1',
//                   'Department 2',
//                   'Department 3',
//                   'Department 4'
//                 ].map<DropdownMenuItem<String>>((String department) {
//                   return DropdownMenuItem<String>(
//                     value: department,
//                     child: Text(department),
//                   );
//                 }).toList(),
//               ),
//             ),
//             //priority
//             Text('Priority:', style: boldTextStyle),
//             const SizedBox(width: 10),
//             DropdownButton<String>(
//               borderRadius: BorderRadius.circular(10),
//               isExpanded: true,
//               value: selectedPriority,
//               onChanged: (value) {
//                 setState(() {
//                   selectedPriority = value!;
//                 });
//               },
//               items: ['Priority 1', 'Priority 2', 'Priority 3', 'Priority 4']
//                   .map<DropdownMenuItem<String>>((String priority) {
//                 return DropdownMenuItem<String>(
//                   value: priority,
//                   child: Text(priority),
//                 );
//               }).toList(),
//             ),

//             //deadline
//             Text('Deadline:', style: boldTextStyle),
//             const SizedBox(width: 10),
//             const SizedBox(
//               width: 180,
//               child: TextField(
//                 decoration: InputDecoration(
//                   hintText: 'Enter deadline',
//                 ),
//               ),
//             ),
//             const SizedBox(height: 10),
//             Row(children: [
//               Text('Stages:', style: boldTextStyle),
//               const SizedBox(width: 10),
//               ElevatedButton.icon(
//                   onPressed: () {
//                     //add stage
//                     stages.add(Stage(name: 'Stage ${stages.length + 1}'));
//                   },
//                   icon: const Icon(Icons.add),
//                   label: const Text('Add')),
//             ]),
//             const SizedBox(height: 10),
//           ],
//         ),
//       ),
//     );
//   }
// }
