import 'package:flutter/material.dart';
import 'package:third_eye/src/helpers/date_time_helpers.dart';
import 'package:third_eye/src/helpers/styles.dart';
import 'package:third_eye/src/theme.dart';

class ProjectSchedulerManagerView extends StatelessWidget {
  const ProjectSchedulerManagerView({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(children: [
            const StatusSectionCard(
              status: "Not Started",
              color: Colors.red,
            ),
            ProjectCard(
              title: "Complete the lead list for the 1st batch of Product X",
              tags: const ["Sales", "Project X"],
              date: DateTime(2024, 6, 11),
            ),
            ProjectCard(
              title: "Complete the lead list for the 1st batch of Product X",
              tags: const ["Sales", "Project X"],
              date: DateTime(2024, 6, 11),
            ),
          ]),
          Column(children: [
            const StatusSectionCard(
              status: "In Progress",
              color: Colors.orange,
            ),
            ProjectCard(
              title: "Complete the lead list for the 1st batch of Product X",
              tags: const ["Sales", "Project X"],
              date: DateTime(2024, 6, 11),
            ),
            ProjectCard(
              title: "Complete the lead list for the 1st batch of Product X",
              tags: const ["Sales", "Project X"],
              date: DateTime(2024, 6, 11),
            ),
          ]),
          Column(children: [
            const StatusSectionCard(
              status: "Completed",
              color: Colors.green,
            ),
            ProjectCard(
              title: "Complete the lead list for the 1st batch of Product X",
              tags: const ["Sales", "Project X"],
              date: DateTime(2024, 6, 11),
            ),
            ProjectCard(
              title: "Complete the lead list for the 1st batch of Product X",
              tags: const ["Sales", "Project X"],
              date: DateTime(2024, 6, 11),
            ),
          ]),
          const ProjectSchedulerManagerViewButtons(),
        ],
      ),
    );
  }
}

class StatusSectionCard extends StatelessWidget {
  const StatusSectionCard(
      {super.key, required this.status, required this.color});
  final Color color;
  final String status;
  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color.fromARGB(255, 217, 217, 217),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: SizedBox(
          width: 200,
          child: Row(
            children: [
              Icon(Icons.circle, color: color),
              const SizedBox(width: 10),
              Text(status, style: const TextStyle(fontWeight: FontWeight.bold)),
            ],
          ),
        ),
      ),
    );
  }
}

class ProjectCard extends StatelessWidget {
  const ProjectCard({
    super.key,
    required this.title,
    required this.tags,
    required this.date,
    //TODO take an ID to be able to edit it
  });
  final String title;
  final List<String> tags;
  final DateTime date;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color.fromARGB(255, 227, 243, 255),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: SizedBox(
          width: 200,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title),
              ...tags.map((tag) => Padding(
                    padding: const EdgeInsets.only(top: 10.0),
                    child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          minimumSize: const Size(0, 0),
                        ),
                        child: Text(tag)),
                  )),
              const SizedBox(height: 10),
              Text(dateTimeToDDMMMMYYYY(date),
                  style: const TextStyle(fontWeight: FontWeight.bold)),
            ],
          ),
        ),
      ),
    );
  }
}

class ProjectSchedulerManagerViewButtons extends StatelessWidget {
  const ProjectSchedulerManagerViewButtons({super.key});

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
              style: customElevatedButtonTheme.copyWith(
                minimumSize:
                    const MaterialStatePropertyAll(Size.fromHeight(60)),
                backgroundColor: const MaterialStatePropertyAll(
                  Colors.orange,
                ),
                foregroundColor:  MaterialStatePropertyAll(textColor),
              ),
              child: const Text(
                "Add",
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {},
              style: customElevatedButtonTheme.copyWith(
                minimumSize:
                    const MaterialStatePropertyAll(Size.fromHeight(60)),
                backgroundColor: const MaterialStatePropertyAll(
                  Color.fromARGB(255, 255, 199, 0),
                ),
                foregroundColor:  MaterialStatePropertyAll(textColor),
              ),
              child: const Text(
                "Edit",
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {},
              style: customElevatedButtonTheme.copyWith(
                minimumSize:
                    const MaterialStatePropertyAll(Size.fromHeight(60)),
                backgroundColor: const MaterialStatePropertyAll(
                  Color.fromARGB( 255, 255, 222, 89),
                ),
                foregroundColor:  MaterialStatePropertyAll(textColor),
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
