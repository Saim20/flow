import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flow/constants/static_data.dart';
import 'package:flow/constants/theme.dart';
import 'package:flow/helpers/result_processor.dart';
import 'package:flow/helpers/styles.dart';
import 'package:flow/models/notice.dart';
import 'package:flow/services/data/data_controller.dart';
import 'package:flow/widgets/date_time_picker.dart';
import 'package:flow/widgets/input_header.dart';
import 'package:flow/widgets/loading_button.dart';
import 'package:flow/widgets/section_header.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AddNoticeView extends StatefulWidget {
  const AddNoticeView({super.key});

  static const String routeName = '/add-notice';

  @override
  State<AddNoticeView> createState() => _AddNoticeViewState();
}

class _AddNoticeViewState extends State<AddNoticeView> {
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  TextEditingController titleController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  late DateTime publishedAt;
  late DateTime endDate;
  late String category;
  late String priority;

  List<String> departments = [];
  List<Uint8List> attachments = [];
  List<String> attachmentNames = [];

  @override
  void initState() {
    endDate = DateTime.now().add(const Duration(days: 5));
    category = noticeCategories[0];
    priority = noticePriorities[1];
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              //title
              SectionHeader(title: 'Add Notice'),
              const SizedBox(height: 10),
              InputHeader(title: 'Title'),
              const SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: defaultPadding, vertical: defaultPadding10),
                child: TextFormField(
                  controller: titleController,
                  decoration: const InputDecoration(hintText: 'Title'),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter a title';
                    }
                    return null;
                  },
                ),
              ),
              const SizedBox(height: 10),
              InputHeader(title: 'Description'),
              const SizedBox(height: 10),
              //description
              Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: defaultPadding, vertical: defaultPadding10),
                child: TextFormField(
                  controller: descriptionController,
                  minLines: 5,
                  maxLines: 8,
                  decoration: const InputDecoration(hintText: 'Description'),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter a description';
                    }
                    return null;
                  },
                ),
              ),
              //end date
              DateTimePicker(
                label: 'Until',
                date: endDate,
                onChanged: (DateTime value) {
                  setState(() {
                    endDate = value;
                  });
                },
              ),
            ],
          ),
        ),
        // department checkboxes
        const SizedBox(height: 10),
        InputHeader(title: 'Departments'),
        const SizedBox(height: 10),
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: defaultPadding,
          ),
          child: Column(
            children: [
              ...dataController.departments.map((department) {
                return CheckboxListTile(
                  title: Text(department),
                  value: departments.contains(department),
                  onChanged: (value) {
                    if (value == true) {
                      departments.add(department);
                    } else {
                      departments.remove(department);
                    }
                    setState(() {});
                  },
                );
              }).toList(),
            ],
          ),
        ),
        // category dropdown
        const SizedBox(height: 10),
        InputHeader(title: 'Category'),
        const SizedBox(height: 10),
        Padding(
          padding: const EdgeInsets.symmetric(
              horizontal: defaultPadding, vertical: defaultPadding10),
          child: DropdownButtonFormField<String>(
            value: category,
            onChanged: (value) {
              setState(() {
                category = value!;
              });
            },
            items: noticeCategories
                .map((category) => DropdownMenuItem(
                      value: category,
                      child: Text(category),
                    ))
                .toList(),
            decoration: const InputDecoration(
              hintText: 'Category',
            ),
          ),
        ),
        // priority dropdown
        const SizedBox(height: 10),
        InputHeader(title: 'Priority'),
        const SizedBox(height: 10),
        Padding(
          padding: const EdgeInsets.symmetric(
              horizontal: defaultPadding, vertical: defaultPadding10),
          child: DropdownButtonFormField<String>(
            value: priority,
            onChanged: (value) {
              setState(() {
                priority = value!;
              });
            },
            items: noticePriorities
                .map((priority) => DropdownMenuItem(
                      value: priority,
                      child: Text(priority),
                    ))
                .toList(),
            decoration: const InputDecoration(
              hintText: 'Priority',
            ),
          ),
        ),
        // add attachments button
        Padding(
          padding: const EdgeInsets.symmetric(
              horizontal: defaultPadding, vertical: defaultPadding10),
          child: ElevatedButton.icon(
            onPressed: () async {
              // add attachments
              FilePickerResult? result =
                  await FilePicker.platform.pickFiles(allowMultiple: true);
              if (result != null) {
                for (var file in result.files) {
                  attachments.add(file.bytes!);
                  attachmentNames.add(file.name);
                }
                setState(() {});
              }
            },
            style: const ButtonStyle(
              backgroundColor: WidgetStatePropertyAll(blue5),
              foregroundColor: WidgetStatePropertyAll(Colors.white),
            ),
            label: const Text('Add Attachments'),
            icon: const Icon(Icons.attach_file),
          ),
        ),
        if (attachments.isNotEmpty)
          // attachments list
          Padding(
            padding: const EdgeInsets.symmetric(
                horizontal: defaultPadding, vertical: defaultPadding10),
            child: Column(
              children: [
                for (var i = 0; i < attachments.length; i++)
                  Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Row(
                      children: [
                        const Icon(Icons.attach_file, size: 30),
                        Text(
                          attachmentNames[i],
                          style: const TextStyle(
                            fontSize: 18,
                          ),
                        ),
                        IconButton(
                          onPressed: () {
                            attachments.removeAt(i);
                            attachmentNames.removeAt(i);
                            setState(() {});
                          },
                          icon: const Icon(Icons.delete),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        //add news button
        Padding(
          padding: const EdgeInsets.symmetric(
              horizontal: defaultPadding, vertical: defaultPadding10),
          child: LoadingButton(
            onPressed: () async {
              if (formKey.currentState!.validate()) {
                // add news
                final news = Notice(
                  title: titleController.text,
                  description: descriptionController.text,
                  publishedAt: DateTime.now(),
                  endDate: endDate,
                  attachmentLinks: [],
                  attachmentNames: [],
                  departments: departments,
                  category: category,
                  priority: priority,
                );

                final result = await dataController.addNotice(
                    news, attachments, attachmentNames);
                resultProcessor(
                  result: result,
                  successMessage: 'Notice added!',
                  context: context,
                );
                if (result == 'success') {
                  context.pop();
                }
              }
            },
            child: const Text('Add Notice'),
          ),
        )
      ],
    );
  }
}
