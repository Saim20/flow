import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flow/helpers/result_processor.dart';
import 'package:flow/helpers/styles.dart';
import 'package:flow/models/lead.dart';
import 'package:flow/models/comment.dart';
import 'package:flow/models/employee.dart';
import 'package:flow/services/processes_controller.dart';
import 'package:flow/widgets/comment_card.dart';
import 'package:flow/services/auth/auth_controller.dart';
import 'package:flow/services/data/data_controller.dart';
import 'package:flow/widgets/loading_button.dart';
import 'package:flow/widgets/text_field_button.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class LeadDetailsView extends StatefulWidget {
  const LeadDetailsView({
    super.key,
    required this.lead,
  });

  static const routeName = '/lead-details';
  final Lead lead;

  @override
  State<LeadDetailsView> createState() => _LeadDetailsViewState();
}

class _LeadDetailsViewState extends State<LeadDetailsView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.lead.name),
      ),
      body: Padding(
        padding: const EdgeInsets.all(defaultPadding),
        child: ListView(
          children: [
            DetailsSection(lead: widget.lead),
            CommentsSection(lead: widget.lead)
          ],
        ),
      ),
    );
  }
}

class CommentsSection extends StatelessWidget {
  const CommentsSection({
    super.key,
    required this.lead,
  });

  final Lead lead;

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: processesController.getClientComments(lead),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          return Text('Error: ${snapshot.error}');
        }
        return Column(
          children: [
            for (var comment in snapshot.data as List<Comment>)
              CommentCard(comment: comment),
          ],
        );
      },
    );
  }
}

class DetailsSection extends StatefulWidget {
  const DetailsSection({
    super.key,
    required this.lead,
  });

  final Lead lead;

  @override
  State<DetailsSection> createState() => _DetailsSectionState();
}

class _DetailsSectionState extends State<DetailsSection> {
  Uint8List? file;

  String name = 'File 1';
  TextEditingController commentController = TextEditingController();

  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          widget.lead.name,
          style: const TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          widget.lead.description,
          style: const TextStyle(
            fontSize: 18,
          ),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            const Text('Industry:',
                style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(width: 10),
            Text(widget.lead.industry ?? 'Unspecified'),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            const Text('Process:',
                style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(width: 10),
            Text(processesController.processes[widget.lead.processId] == null
                ? 'None'
                : processesController.processes[widget.lead.processId]!.name),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            const Text('Current Stage:',
                style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(width: 10),
            Text(widget.lead.currentStage ?? 'None'),
          ],
        ),
        const SizedBox(height: 10),
        // Upload attachment
        TextFieldButton(
          label: file == null ? 'Upload Attachment' : "Change Attachment",
          onTap: () async {
            FilePickerResult? result = await FilePicker.platform.pickFiles();
            if (result != null) {
              file = result.files.single.bytes!;
              name = result.files.single.name;
              setState(() {});
            }
          },
        ),
        const SizedBox(height: 10),
        if (file != null)
          Row(
            children: [
              const Icon(
                Icons.file_present,
                size: 30,
              ),
              Text(
                name,
                style: const TextStyle(
                  fontSize: 18,
                ),
              ),
              IconButton(
                onPressed: () {
                  file = null;
                  name = 'File 1';
                  setState(() {});
                },
                icon: const Icon(Icons.delete),
              ),
            ],
          ),
        if (file != null) const SizedBox(height: 10),
        if (file != null)
          LoadingButton(
            onPressed: () async {
              // Upload file
              String result = await processesController.uploadFileToLead(
                  lead: widget.lead, file: file!, name: name);

              resultProcessor(
                result: result,
                successMessage: 'File Uploaded',
                context: context,
              );

              setState(() {
                file = null;
                name = 'File 1';
              });
            },
            child: const Text('Upload'),
          ),
        if (file != null) const SizedBox(height: 10),
        ListenableBuilder(
          listenable: processesController,
          builder: (context, child) {
            return Column(
              children: [
                for (var file in widget.lead.files.entries)
                  InkWell(
                    onTap: () {
                      launchUrl(Uri.parse(file.value));
                    },
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Row(
                          children: [
                            Text(
                              file.key,
                              style: const TextStyle(
                                fontSize: 18,
                              ),
                            ),
                            IconButton(
                              onPressed: () async {
                                String result =
                                    await processesController.deleteFile(
                                        lead: widget.lead, name: file.key);

                                resultProcessor(
                                  result: result,
                                  successMessage: 'File Deleted',
                                  context: context,
                                );
                              },
                              icon: const Icon(Icons.delete),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
        const SizedBox(height: 10),
        // Add comment
        Form(
          key: formKey,
          child: Column(
            children: [
              TextFormField(
                controller: commentController,
                maxLines: 3,
                decoration: InputDecoration(
                  hintText: 'Add Comment',
                  suffix: IconButton(
                    onPressed: () async {
                      if (formKey.currentState!.validate()) {
                        Comment comment = Comment(
                          commenter: Employee(
                            id: authController.user!.uid,
                            name: authController.user!.fullname,
                            email: authController.user!.email,
                            updated: DateTime.now(),
                            education: [],
                          ),
                          comment: commentController.text,
                          time: DateTime.now(),
                          leadId: widget.lead.id,
                        );

                        String result =
                            await dataController.uploadComment(comment);

                        resultProcessor(
                          result: result,
                          successMessage: 'Comment Added',
                          context: context,
                        );

                        commentController.clear();
                      }
                    },
                    icon: const Icon(Icons.send),
                  ),
                ),
                validator: (value) {
                  if (value!.isEmpty) {
                    return 'Comment cannot be empty';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ],
    );
  }
}
