import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:third_eye/services/auth_controller.dart';
import 'package:third_eye/services/data_controller.dart';
import 'package:third_eye/helpers/colors.dart';
import 'package:third_eye/helpers/result_processor.dart';
import 'package:third_eye/helpers/styles.dart';
import 'package:third_eye/models/process.dart';
import 'package:third_eye/data/theme.dart';
import 'package:third_eye/widgets/loading_button.dart';

class CreateProcessView extends StatefulWidget {
  const CreateProcessView({
    super.key,
    required this.process,
  });

  static const routeName = '/create_process';

  final Process? process;

  @override
  State<CreateProcessView> createState() => _CreateProcessViewState();
}

class _CreateProcessViewState extends State<CreateProcessView> {
  final TextEditingController nameController = TextEditingController();
  final List<TextEditingController> stageNameControllers = [];
  final List<Color> stageColors = [];
  List<String> selectedDepartments = [];
  late List<String> allDepartments;
  String? selectedDepartment;

  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  final List<Color> selectColorFrom = [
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
  void initState() {
    allDepartments = [...dataController.departments];
    selectedDepartment = allDepartments[0];
    if (widget.process != null) {
      nameController.text = widget.process!.name;
      selectedDepartments = widget.process!.departments;
      for (var stage in widget.process!.stages) {
        stageNameControllers.add(TextEditingController(text: stage.name));
        stageColors.add(stage.color);
      }

      allDepartments.removeWhere((element) {
        return selectedDepartments.contains(element);
      });
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.process == null ? 'Create Process' : 'Update Process',
        ),
      ),
      body: Form(
        key: formKey,
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: defaultPadding),
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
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
                  validator: (value) {
                    if (value!.isEmpty) {
                      return 'Please enter process name';
                    }
                    return null;
                  },
                ),
              ],
            ),
            const SizedBox(height: 20),
            const Padding(
              padding: EdgeInsets.fromLTRB(8, 8, 8, 8),
              child: Text('Departments', style: TextStyle(fontSize: 16)),
            ),
            Row(
              children: [
                Expanded(
                  child: DropdownButtonFormField<String>(
                    value: selectedDepartment,
                    decoration: const InputDecoration(hintText: 'Department'),
                    validator: (value) {
                      if (selectedDepartments.isEmpty) {
                        return 'Please select at least one department';
                      }
                      return null;
                    },
                    items: allDepartments.map((department) {
                      return DropdownMenuItem(
                        value: department,
                        child: Text(department),
                      );
                    }).toList(),
                    onChanged: (newValue) {
                      setState(() {
                        selectedDepartment = newValue!;
                      });
                    },
                  ),
                ),
                const SizedBox(width: 10),
                IconButton.filled(
                  color: Colors.white,
                  onPressed: allDepartments.isEmpty
                      ? null
                      : () {
                          setState(() {
                            allDepartments.remove(selectedDepartment);
                            selectedDepartments.add(selectedDepartment!);
                            selectedDepartment = allDepartments.isNotEmpty
                                ? allDepartments.first
                                : null;
                          });
                        },
                  icon: const Icon(Icons.add),
                ),
              ],
            ),
            const SizedBox(height: 10),
            ListView(
              shrinkWrap: true,
              children: selectedDepartments.map((department) {
                return ListTile(
                  title: Text(department),
                  trailing: IconButton(
                    onPressed: () {
                      setState(() {
                        selectedDepartment = department;
                        allDepartments.add(department);
                        selectedDepartments.remove(department);
                      });
                    },
                    icon: const Icon(Icons.delete),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 20),
            FormField(
              builder: (field) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Stages:', style: blueHeadingStyle),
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
                          label: const Text('Add'),
                        ),
                      ],
                    ),
                    if (!field.isValid)
                      const Text(
                        'Please add at least one stage',
                        style: TextStyle(
                          color: Colors.red,
                          fontSize: 12,
                        ),
                      ),
                  ],
                );
              },
              validator: (value) {
                if (stageNameControllers.isEmpty) {
                  return 'Please add at least one stage';
                }
                return null;
              },
              // child: Row(
              //   children: [
              //     const Text('Stages:', style: blueHeadingStyle),
              //     const SizedBox(width: 10),
              //     ElevatedButton.icon(
              //         onPressed: () {
              //           // Add controllers
              //           setState(() {
              //             stageNameControllers.add(TextEditingController());
              //             stageColors.add(Colors.blue);
              //           });
              //         },
              //         icon: const Icon(Icons.add),
              //         label: const Text('Add')),
              //   ],
              // ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              height: 270,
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
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('Stage ${index + 1}:',
                                    style: boldTextStyle),
                                IconButton(
                                  onPressed: () {
                                    setState(() {
                                      stageNameControllers.removeAt(index);
                                      stageColors.removeAt(index);
                                    });
                                  },
                                  icon: const Icon(Icons.delete),
                                ),
                              ],
                            ),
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
                            const Text('Color:', style: boldTextStyle),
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
                      name: stageNameControllers[i].text.trim(),
                      color: stageColors[i],
                      processId: '',
                    ));
                  }
                  // Save process
                  Process process = Process(
                    id: widget.process?.id,
                    name: nameController.text.trim(),
                    stages: stages,
                    uid: authController.user!.uid,
                    departments: selectedDepartments,
                  );
                  String result;
                  if (widget.process == null) {
                    result = await dataController.uploadProcess(process);
                    if (result == 'failed') {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Failed to create process'),
                        ),
                      );
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Process created successfully'),
                        ),
                      );
                      context.pop();
                    }
                  } else {
                    result = await dataController.updateProcess(process);
                    resultProcessor(
                      result: result,
                      successMessage: 'Successfully updated Process',
                      context: context,
                    );
                    context.pop();
                  }
                }
              },
              child: const Text('Confirm'),
            ),
            const SizedBox(
              height: defaultPadding,
            )
          ],
        ),
      ),
    );
  }
}
