import 'package:flutter/material.dart';
import 'package:third_eye/src/controllers/auth/auth_controller.dart';
import 'package:third_eye/src/helpers/responsiveness.dart';
import 'package:third_eye/src/helpers/styles.dart';
import 'package:third_eye/src/theme.dart';

class NewsEditButtons extends StatelessWidget {
  const NewsEditButtons({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.add_circle),
        ),
        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.edit),
        ),
        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.delete),
        ),
      ],
    );
  }
}
class NewsAndRemindersSection extends StatefulWidget {
  const NewsAndRemindersSection({
    super.key,
  });

  @override
  State<NewsAndRemindersSection> createState() =>
      _NewsAndRemindersSectionState();
}

class _NewsAndRemindersSectionState extends State<NewsAndRemindersSection> {
  int selection = 0;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  //segmented buttons for all, unread, and marked
                  SizedBox(
                    width: 320,
                    child: SegmentedButton(
                        style: ButtonStyle(
                          textStyle: WidgetStateProperty.resolveWith<TextStyle>(
                            (Set<WidgetState> states) {
                              if (states.contains(WidgetState.selected)) {
                                return const TextStyle(
                                  fontWeight: FontWeight.bold,
                                );
                              }
                              return const TextStyle();
                            },
                          ),
                          backgroundColor:
                              const WidgetStatePropertyAll(Colors.transparent),
                        ),
                        selected: {selection},
                        onSelectionChanged: (set) {
                          setState(() {
                            selection = set.first;
                          });
                        },
                        segments: const [
                          ButtonSegment(
                            value: 0,
                            label: Text('All'),
                          ),
                          ButtonSegment(
                            value: 1,
                            label: Text('Unread'),
                          ),
                          ButtonSegment(
                            value: 2,
                            label: Text('Marked'),
                          ),
                        ]),
                  ),
                  const SizedBox(height: 10),

                  //TODO get list of news
                  const NewsTile(
                    title:
                        "1. Everyone needs to fill up the HR Survey by 30th May.",
                    description:
                        "     Link: www.upturn.com.bd/hr/performance_evaluation",
                  ),
                  const NewsTile(
                      title:
                          "2. Eid-ul-Adha holidays are from 16th June to 19th June.",
                      description: ""),
                  const NewsTile(
                      title:
                          "3. Visiting card of Mr. X and Mr. Y is ready. Kindly collect it from the Admin building.",
                      description: ""),
                ],
              ),
            ),
          ),
        ),
        if (authController.user!.role == 'manager')
          const SizedBox(
            width: 20,
          ),
        if (authController.user!.role == 'manager' && isWideScreen(context))
          const NewsButtons()
      ],
    );
  }
}

class NewsTile extends StatefulWidget {
  const NewsTile({
    super.key,
    required this.title,
    required this.description,
  });
  final String title;
  final String description;

  @override
  State<NewsTile> createState() => _NewsTileState();
}

class _NewsTileState extends State<NewsTile> {
  bool starred = false;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(widget.title,
          style: TextStyle(fontWeight: FontWeight.bold, color: textColor)),
      subtitle: widget.description.isEmpty ? null : Text(widget.description),
      trailing: IconButton(
        icon: starred
            ? Icon(
                Icons.star,
                color: buttonColor,
              )
            : const Icon(Icons.star_border),
        onPressed: () {
          setState(() {
            starred = !starred;
          });
        },
      ),
    );
  }
}

class NewsButtons extends StatelessWidget {
  const NewsButtons({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: SizedBox(
        width: 100,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          mainAxisSize: MainAxisSize.min,
          children: [
            ElevatedButton(
              onPressed: () {
                //TODO: Add News
              },
              style: customElevatedButtonStyle.copyWith(
                minimumSize: const WidgetStatePropertyAll(Size.fromHeight(60)),
                backgroundColor: WidgetStatePropertyAll(
                  Colors.blue.shade900,
                ),
                foregroundColor: const WidgetStatePropertyAll(Colors.white),
              ),
              child: const Text(
                "Add",
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {},
              style: customElevatedButtonStyle.copyWith(
                minimumSize: const WidgetStatePropertyAll(Size.fromHeight(60)),
                backgroundColor: WidgetStatePropertyAll(
                  Colors.blue.shade800,
                ),
                foregroundColor: const WidgetStatePropertyAll(Colors.white),
              ),
              child: const Text(
                "Edit",
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {},
              style: customElevatedButtonStyle.copyWith(
                minimumSize: const WidgetStatePropertyAll(Size.fromHeight(60)),
                backgroundColor: WidgetStatePropertyAll(
                  Colors.blue.shade600,
                ),
                foregroundColor: const WidgetStatePropertyAll(Colors.white),
              ),
              child: const Text(
                "Delete",
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
