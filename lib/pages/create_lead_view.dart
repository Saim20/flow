import 'package:flow/services/processes_controller.dart';
import 'package:flow/widgets/input_header.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flow/services/auth/auth_controller.dart';
import 'package:flow/services/data/data_controller.dart';
import 'package:flow/helpers/result_processor.dart';
import 'package:flow/helpers/styles.dart';
import 'package:flow/models/lead.dart';
import 'package:flow/models/employee.dart';
import 'package:flow/models/process.dart';
import 'package:flow/widgets/loading_button.dart';
import 'package:flow/widgets/multi_select_chip.dart';

class CreateLeadView extends StatefulWidget {
  const CreateLeadView({
    super.key,
    this.lead,
    required this.process,
  });

  static const routeName = '/create-lead';

  final Lead? lead;
  final Process process;

  @override
  State<CreateLeadView> createState() => _CreateLeadViewState();
}

class _CreateLeadViewState extends State<CreateLeadView> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController industryController = TextEditingController();
  String? selectedStage;
  Employee? selectedLead;
  List<Employee> selectedEmployees = [];
  bool isLoading = false;
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  void initState() {
    if (widget.lead != null) {
      nameController.text = widget.lead!.name;
      descriptionController.text = widget.lead!.description;
      industryController.text = widget.lead!.industry ?? '';
      selectedStage = widget.lead!.currentStage;
      selectedLead = widget.lead!.lead;
      selectedEmployees = widget.lead!.employees;
      if (selectedLead != null) {
        selectedEmployees.add(selectedLead!);
      }
    } else {
      selectedStage = widget.process.stages.first.name;
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.lead == null ? 'Create Lead' : 'Update Lead'),
      ),
      body: Form(
        key: formKey,
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: defaultPadding),
          children: [
            InputHeader(title: 'Lead Name'),
            const SizedBox(height: 10),
            TextFormField(
              controller: nameController,
              decoration: const InputDecoration(hintText: 'Lead Name'),
              validator: (value) {
                if (value?.isEmpty ?? true) {
                  return 'Please enter a Lead name';
                }
                return null;
              },
            ),
            const SizedBox(height: 20),
            InputHeader(title: 'Description'),
            const SizedBox(height: 10),
            TextFormField(
              controller: descriptionController,
              decoration: const InputDecoration(hintText: 'Description'),
              maxLines: 3,
              validator: (value) {
                if (value?.isEmpty ?? true) {
                  return 'Please enter a description';
                }
                return null;
              },
            ),
            const SizedBox(height: 20),
            InputHeader(title: 'Industry'),
            const SizedBox(height: 10),
            TextFormField(
              controller: industryController,
              decoration: const InputDecoration(hintText: 'Industry'),
            ),
            const SizedBox(height: 20),
            InputHeader(title: 'Current Stage'),
            const SizedBox(height: 10),
            DropdownButtonFormField<String>(
              value: selectedStage,
              decoration: const InputDecoration(hintText: 'Current Stage'),
              items: widget.process.stages.map((Stage stage) {
                return DropdownMenuItem(
                  value: stage.name,
                  child: Text(stage.name),
                );
              }).toList(),
              onChanged: (String? newValue) {
                setState(() {
                  selectedStage = newValue;
                });
              },
            ),
            const SizedBox(height: 20),
            MultiSelectChip(
              dataController.employees.values.toList(),
              onSelectionChanged: (selectedList) {
                setState(() {
                  selectedEmployees = selectedList;
                  if (!selectedEmployees.contains(selectedLead)) {
                    selectedLead = null;
                  }
                });
              },
              selectedChoices: selectedEmployees,
              text: "Select Employees",
            ),
            const SizedBox(height: 20),
            InputHeader(title: 'Lead lead'),
            const SizedBox(height: 10),
            DropdownButtonFormField<String>(
              value: selectedLead?.id,
              decoration: const InputDecoration(hintText: 'Lead Lead'),
              items: selectedEmployees.map((entry) {
                return DropdownMenuItem(
                  value: entry.id,
                  child: Text(entry.name),
                );
              }).toList(),
              onChanged: (String? newValue) {
                setState(() {
                  selectedLead = newValue != null
                      ? dataController.employees[newValue]
                      : null;
                });
              },
            ),
            const SizedBox(height: 20),
            LoadingButton(
              style: defaultBlueElevatedButtonStyle,
              onPressed: () async {
                if (widget.lead == null) {
                  await submit(context);
                } else {
                  // ? Ask for confirmation before updating the project
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: const Text('Confirm Update'),
                      content: const Text(
                          'Are you sure you want to update this lead?'),
                      actions: [
                        TextButton(
                          onPressed: () => context.pop(),
                          child: const Text('Cancel'),
                        ),
                        TextButton(
                          onPressed: () async {
                            await submit(context);
                          },
                          child: const Text('Confirm'),
                        ),
                      ],
                    ),
                  );
                }
              },
              child: const Text('Confirm'),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Future<void> submit(BuildContext context) async {
    if (formKey.currentState!.validate()) {
      if (selectedLead != null) {
        selectedEmployees.remove(selectedLead);
      }
      Lead lead = Lead(
        id: widget.lead?.id,
        name: nameController.text.trim(),
        description: descriptionController.text.trim(),
        employees: selectedEmployees,
        lead: selectedLead,
        processId: widget.process.id!,
        currentStage: selectedStage,
        uid: authController.user!.uid,
        industry: industryController.text,
        files: {},
      );

      String result;
      if (widget.lead == null) {
        result = await processesController.uploadLead(lead);
        if (result == 'failed') {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Failed to create lead'),
            ),
          );
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Lead created successfully'),
            ),
          );
          context.pop();
        }
      } else {
        result = await processesController.updateLead(lead);
        resultProcessor(
          result: result,
          context: context,
          successMessage: 'Lead updated successfully',
        );
        context.pop();
      }
    }
  }
}
