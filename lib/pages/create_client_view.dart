import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:third_eye/services/auth_controller.dart';
import 'package:third_eye/services/data_controller.dart';
import 'package:third_eye/helpers/result_processor.dart';
import 'package:third_eye/helpers/styles.dart';
import 'package:third_eye/models/client.dart';
import 'package:third_eye/models/member.dart';
import 'package:third_eye/models/process.dart';
import 'package:third_eye/widgets/loading_button.dart';
import 'package:third_eye/widgets/multi_select_chip.dart';

class CreateClientView extends StatefulWidget {
  const CreateClientView({
    super.key,
    this.client,
    required this.process,
  });

  static const routeName = '/create_client';

  final Client? client;
  final Process process;

  @override
  State<CreateClientView> createState() => _CreateClientViewState();
}

class _CreateClientViewState extends State<CreateClientView> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController industryController = TextEditingController();
  String? selectedStage;
  Member? selectedLead;
  List<Member> selectedEmployees = [];
  bool isLoading = false;
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  void initState() {
    if (widget.client != null) {
      nameController.text = widget.client!.name;
      descriptionController.text = widget.client!.description;
      industryController.text = widget.client!.industry ?? '';
      selectedStage = widget.client!.currentStage;
      selectedLead = widget.client!.lead;
      selectedEmployees = widget.client!.employees;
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
        title: Text(widget.client == null ? 'Create Client' : 'Update Client'),
      ),
      body: Form(
        key: formKey,
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: defaultPadding),
          children: [
            TextFormField(
              controller: nameController,
              decoration: const InputDecoration(hintText: 'Client Name'),
              validator: (value) {
                if (value?.isEmpty ?? true) {
                  return 'Please enter a Client name';
                }
                return null;
              },
            ),
            const SizedBox(height: 20),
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
            TextFormField(
              controller: industryController,
              decoration: const InputDecoration(hintText: 'Industry'),
            ),
            const SizedBox(height: 20),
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
              dataController.members.values.toList(),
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
            DropdownButtonFormField<String>(
              value: selectedLead?.id,
              decoration: const InputDecoration(hintText: 'Client Lead'),
              items: selectedEmployees.map((entry) {
                return DropdownMenuItem(
                  value: entry.id,
                  child: Text(entry.name),
                );
              }).toList(),
              onChanged: (String? newValue) {
                setState(() {
                  selectedLead = newValue != null
                      ? dataController.members[newValue]
                      : null;
                });
              },
            ),
            const SizedBox(height: 20),
            LoadingButton(
              style: defaultBlueElevatedButtonStyle,
              onPressed: () async {
                if (widget.client == null) {
                  await submit(context);
                } else {
                  // ? Ask for confirmation before updating the project
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: const Text('Confirm Update'),
                      content: const Text(
                          'Are you sure you want to update this client?'),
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
      Client client = Client(
        id: widget.client?.id,
        name: nameController.text.trim(),
        description: descriptionController.text.trim(),
        employees: selectedEmployees,
        lead: selectedLead,
        processId: widget.process.id!,
        currentStage: selectedStage,
        uid: authController.user!.uid,
        startDate: DateTime.now(),
        industry: industryController.text,
      );

      String result;
      if (widget.client == null) {
        result = await dataController.uploadClient(client);
        if (result == 'failed') {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Failed to create client'),
            ),
          );
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Client created successfully'),
            ),
          );
          context.pop();
        }
      } else {
        result = await dataController.updateClient(client);
        resultProcessor(
          result: result,
          context: context,
          successMessage: 'Client updated successfully',
        );
        context.pop();
      }
    }
  }
}
