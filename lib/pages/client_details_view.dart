import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flow/helpers/result_processor.dart';
import 'package:flow/helpers/styles.dart';
import 'package:flow/models/client.dart';
import 'package:flow/models/comment.dart';
import 'package:flow/models/member.dart';
import 'package:flow/widgets/comment_card.dart';
import 'package:flow/services/auth_controller.dart';
import 'package:flow/services/data_controller.dart';
import 'package:flow/widgets/loading_button.dart';
import 'package:flow/widgets/text_field_button.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class ClientDetailsView extends StatefulWidget {
  const ClientDetailsView({
    super.key,
    required this.client,
  });

  static const routeName = '/client_details';
  final Client client;

  @override
  State<ClientDetailsView> createState() => _ClientDetailsViewState();
}

class _ClientDetailsViewState extends State<ClientDetailsView> {
  Uint8List? file;

  TextEditingController nameController = TextEditingController();
  TextEditingController commentController = TextEditingController();

  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  void initState() {
    nameController.text = 'File 1';
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.client.name),
      ),
      body: Padding(
        padding: const EdgeInsets.all(defaultPadding),
        child: ListView(
          children: [
            Text(
              widget.client.name,
              style: const TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              widget.client.description,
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
                Text(widget.client.industry ?? 'Unspecified'),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                const Text('Process:',
                    style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(width: 10),
                Text(dataController.processes[widget.client.processId] == null
                    ? 'None'
                    : dataController.processes[widget.client.processId]!.name),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                const Text('Current Stage:',
                    style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(width: 10),
                Text(widget.client.currentStage ?? 'None'),
              ],
            ),
            const SizedBox(height: 10),
            // Upload attachment
            TextFieldButton(
              label: file == null ? 'Upload Attachment' : "Change Attachment",
              onTap: () async {
                FilePickerResult? result =
                    await FilePicker.platform.pickFiles();
                if (result != null) {
                  file = result.files.single.bytes!;
                  setState(() {});
                }
              },
            ),
            const SizedBox(height: 10),
            if (file != null)
              TextField(
                decoration: const InputDecoration(
                  hintText: 'Attachment Name',
                ),
                controller: nameController,
              ),
            if (file != null) const SizedBox(height: 10),
            if (file != null)
              LoadingButton(
                onPressed: () async {
                  // Upload file
                  String result = await dataController.uploadFileToClient(
                      client: widget.client,
                      file: file!,
                      name: nameController.text);

                  resultProcessor(
                    result: result,
                    successMessage: 'File Uploaded',
                    context: context,
                  );

                  setState(() {
                    file = null;
                    nameController.text = 'File 1';
                  });
                },
                child: const Text('Upload'),
              ),
            if (file != null) const SizedBox(height: 10),
            ListenableBuilder(
              listenable: dataController,
              builder: (context, child) {
                return Column(
                  children: [
                    for (var file in widget.client.files.entries)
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
                                        await dataController.deleteFile(
                                            client: widget.client,
                                            name: file.key);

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
                              commenter: Member(
                                id: authController.user!.uid,
                                name: authController.user!.fullname,
                                email: authController.user!.email,
                              ),
                              comment: commentController.text,
                              time: DateTime.now(),
                              clientId: widget.client.id,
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
            FutureBuilder(
              future: dataController.getClientComments(widget.client),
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
            )
          ],
        ),
      ),
    );
  }
}
