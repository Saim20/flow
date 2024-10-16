import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flow/constants/theme.dart';
import 'package:flow/helpers/result_processor.dart';
import 'package:flow/helpers/styles.dart';
import 'package:flow/models/notice.dart';
import 'package:flow/services/data/data_controller.dart';
import 'package:flow/widgets/date_time_picker.dart';
import 'package:flow/widgets/loading_button.dart';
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

  List<Uint8List> attachments = [];
  List<String> attachmentNames = [];

  @override
  void initState() {
    endDate = DateTime.now().add(const Duration(days: 5));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        Form(
          key: formKey,
          child: Column(
            children: [
              //title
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
              //description
              Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: defaultPadding, vertical: defaultPadding10),
                child: TextFormField(
                  controller: descriptionController,
                  maxLines: 10,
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
              Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: defaultPadding, vertical: defaultPadding10),
                child: DateTimePicker(
                  label: 'End Date',
                  date: endDate,
                  onChanged: (DateTime value) {
                    setState(() {
                      endDate = value;
                    });
                  },
                ),
              ),
            ],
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
