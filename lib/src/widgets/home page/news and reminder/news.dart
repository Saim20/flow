import 'package:flutter/material.dart';
import 'package:third_eye/src/theme.dart';

class NewsAndReminders extends StatefulWidget {
  const NewsAndReminders({super.key});

  @override
  State<NewsAndReminders> createState() => _NewsAndRemindersState();
}

class _NewsAndRemindersState extends State<NewsAndReminders> {
  int selection = 0;
  @override
  Widget build(BuildContext context) {
    return Card(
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
                    backgroundColor: MaterialStateProperty.resolveWith<Color>(
                      (Set<MaterialState> states) {
                        if (states.contains(MaterialState.selected)) {
                          return Color.fromARGB(255, 187, 225, 255);
                        }
                        return Colors.transparent;
                      },
                    ),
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

            //list of news
            const NewsTile(
              title: "1. Everyone needs to fill up the HR Survey by 30th May.",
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
