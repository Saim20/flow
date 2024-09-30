import 'package:flow/helpers/date_time_helpers.dart';
import 'package:flow/helpers/result_processor.dart';
import 'package:flow/models/notice.dart';
import 'package:flow/services/data/data_controller.dart';
import 'package:flow/widgets/loading_icon_button.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class NoticeDetailsView extends StatefulWidget {
  const NoticeDetailsView({
    super.key,
    required this.notice,
  });

  final Notice notice;

  static const String routeName = '/notice-details';

  @override
  State<NoticeDetailsView> createState() => _NoticeDetailsViewState();
}

class _NoticeDetailsViewState extends State<NoticeDetailsView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      widget.notice.title,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(width: 10),
                    LoadingIconButton(
                      onPressed: () async {
                        // Delete notice
                        final result = await dataController
                            .deleteNotice(widget.notice);
                        resultProcessor(
                            result: result,
                            successMessage: 'Notice deleted',
                            context: context);
                        if (result == 'success') {
                          Navigator.of(context).pop();
                        }
                      },
                      icon: const Icon(Icons.delete),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  widget.notice.description,
                  style: const TextStyle(
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 20),
                // Attachments
                if (widget.notice.attachmentLinks.isNotEmpty)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Attachments',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      for (int i = 0;
                          i < widget.notice.attachmentLinks.length;
                          i++)
                        TextButton(
                          onPressed: () {
                            // Open attachment
                            launchUrl(
                                Uri.parse(widget.notice.attachmentLinks[i]));
                          },
                          child: Row(
                            children: [
                              const Icon(Icons.attach_file),
                              Text(
                                widget.notice.attachmentNames[i],
                                style: const TextStyle(
                                  fontSize: 16,
                                  color: Colors.blue,
                                ),
                              ),
                            ],
                          ),
                        ),
                      const SizedBox(height: 10),
                    ],
                  ),
                Text(
                  'Posted on: ${dateTimeToDDMMMMYYYY(widget.notice.publishedAt)}',
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.grey,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Ends on: ${dateTimeToDDMMMMYYYY(widget.notice.endDate)}',
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
