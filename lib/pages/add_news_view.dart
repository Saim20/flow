import 'package:flow/helpers/result_processor.dart';
import 'package:flow/helpers/styles.dart';
import 'package:flow/models/notice.dart';
import 'package:flow/services/data_controller.dart';
import 'package:flow/widgets/date_time_picker.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AddNewsView extends StatefulWidget {
  const AddNewsView({super.key});

  static const String routeName = '/add_notice';

  @override
  State<AddNewsView> createState() => _AddNewsViewState();
}

class _AddNewsViewState extends State<AddNewsView> {
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  TextEditingController titleController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  late DateTime publishedAt;
  late DateTime endDate;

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
                  maxLines: 3,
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
        //add news button
        Padding(
          padding: const EdgeInsets.symmetric(
              horizontal: defaultPadding, vertical: defaultPadding10),
          child: ElevatedButton(
            onPressed: () async {
              if (formKey.currentState!.validate()) {
                // add news
                final news = Notice(
                  title: titleController.text,
                  description: descriptionController.text,
                  publishedAt: DateTime.now(),
                  endDate: endDate,
                  attachments: [],
                );

                final result = await dataController.addNews(news);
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
