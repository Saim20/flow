import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flow/services/auth/auth_controller.dart';
import 'package:flow/services/data/data_controller.dart';
import 'package:flow/helpers/result_processor.dart';
import 'package:flow/helpers/styles.dart';
import 'package:flow/models/process.dart';
import 'package:flow/data/theme.dart';
import 'package:flow/widgets/loading_button.dart';

class CreateProcessView extends StatefulWidget {
  const CreateProcessView({
    super.key,
    required this.process,
  });

  static const routeName = '/create-process';

  final Process? process;

  @override
  State<CreateProcessView> createState() => _CreateProcessViewState();
}

class _CreateProcessViewState extends State<CreateProcessView> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final List<TextEditingController> stageNameControllers = [];
  final List<TextEditingController> stageDescriptionControllers = [];
  List<String> selectedDepartments = [];
  late List<String> allDepartments;
  String? selectedDepartment;

  List<Map<String, dynamic>> stageTracker = [];

  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  void initState() {
    allDepartments = [...dataController.departments];
    selectedDepartment = allDepartments[0];
    if (widget.process != null) {
      nameController.text = widget.process!.name;
      descriptionController.text = widget.process!.description;
      selectedDepartments = widget.process!.departments;
      int counter = 0;
      for (var stage in widget.process!.stages) {
        stageTracker[counter++] = {'name': stage.name, 'changed': false};
        stageNameControllers.add(TextEditingController(text: stage.name));
        stageDescriptionControllers
            .add(TextEditingController(text: stage.description));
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
                const SizedBox(height: 10),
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
                const SizedBox(height: 20),
                const Text(
                  'Process Description:',
                  style: blueHeadingStyle,
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: descriptionController,
                  keyboardType: TextInputType.text,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    hintText: 'Enter process description',
                  ),
                  validator: (value) {
                    if (value!.isEmpty) {
                      return 'Please enter process description';
                    }
                    return null;
                  },
                ),
              ],
            ),
            const SizedBox(height: 10),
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
                const SizedBox(height: 10),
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
                              stageDescriptionControllers
                                  .add(TextEditingController());
                              stageTracker.add({'name': '', 'changed': false});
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
              height: 320,
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: stageNameControllers.length,
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  return SizedBox(
                    width: 430,
                    child: Card(
                      color: blue1,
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
                                      stageDescriptionControllers
                                          .removeAt(index);
                                      stageTracker.removeAt(index);
                                    });
                                  },
                                  icon: const Icon(Icons.delete),
                                ),
                              ],
                            ),
                            const SizedBox(width: 10),
                            TextFormField(
                              controller: stageNameControllers[index],
                              onChanged: (value) {
                                stageTracker[index]['newName'] = value;
                                if (stageTracker[index]['name'] !=
                                    stageTracker[index]['newName']) {
                                  stageTracker[index]['changed'] = true;
                                }
                              },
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
                            const Text('Description:', style: boldTextStyle),
                            const SizedBox(width: 20),
                            // Stage Description
                            TextFormField(
                              controller: stageDescriptionControllers[index],
                              maxLines: 3,
                              keyboardType: TextInputType.text,
                              validator: (value) {
                                if (value!.isEmpty) {
                                  return 'Please enter stage description';
                                }
                                return null;
                              },
                              decoration: const InputDecoration(
                                hintText: 'Enter stage Description',
                              ),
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
                      description: stageDescriptionControllers[i].text.trim(),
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
                    description: descriptionController.text.trim(),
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
                    result = await dataController.updateProcess(
                        process: process, tracker: stageTracker);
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
