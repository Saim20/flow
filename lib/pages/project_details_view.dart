import 'package:flow/helpers/date_time_helpers.dart';
import 'package:flow/helpers/styles.dart';
import 'package:flow/models/project.dart';
import 'package:flow/models/task.dart';
import 'package:flow/pages/all_tasks_view.dart';
import 'package:flow/services/tasks_controller.dart';
import 'package:flow/widgets/section_header.dart';
import 'package:flow/widgets/task_card.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ProjectDetailsView extends StatelessWidget {
  const ProjectDetailsView({
    super.key,
    required this.project,
  });

  final Project project;

  static const routeName = '/project-details';

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        SectionHeader(title: 'Name'),
        const SizedBox(height: 10),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: defaultPadding),
          child: Text(
            project.name,
            style: const TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(height: 10),
        SectionHeader(title: 'Description'),
        const SizedBox(height: 10),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: defaultPadding),
          child: Text(project.description),
        ),
        const SizedBox(height: 10),
        SectionHeader(title: 'Departments'),
        const SizedBox(height: 10),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: defaultPadding),
          child: Row(
            children: [
              for (var department in project.departments)
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Chip(
                    label: Text(department),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        SectionHeader(title: 'Lead'),
        const SizedBox(height: 10),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: defaultPadding),
          child: ListTile(
            leading: Icon(Icons.person),
            title: Text(project.lead.name),
            subtitle: Text(project.lead.email),
          ),
        ),
        // Start date and end date
        const SizedBox(height: 10),
        SectionHeader(title: 'Start and End Date'),
        const SizedBox(height: 10),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: defaultPadding),
          child: Column(
            children: [
              ListTile(
                leading: Icon(Icons.calendar_today),
                title: Text('Start Date'),
                subtitle: Text(dateTimeToDDMMMMYYYY(project.startDate)),
              ),
              ListTile(
                leading: Icon(Icons.calendar_today),
                title: Text('End Date'),
                subtitle: Text(dateTimeToDDMMMMYYYY(project.endDate)),
              ),
            ],
          ),
        ),
        SizedBox(
          height: 275,
          child: ListView(
            shrinkWrap: true,
            scrollDirection: Axis.horizontal,
            children: [
              const SizedBox(
                width: defaultPadding,
              ),
              ...project.milestones.map((milestone) {
                return SizedBox(
                  width: 430,
                  height: 270,
                  child: Card(
                    color: Theme.of(context).colorScheme.secondary,
                    child: ListenableBuilder(
                        listenable: tasksController,
                        builder: (context, child) {
                          List<Task> tasksInMilestone = milestone.tasks;
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding:
                                    const EdgeInsets.fromLTRB(20, 15, 17, 8),
                                child: Text(
                                  milestone.name,
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 20,
                                    color: Theme.of(context)
                                        .colorScheme
                                        .onSecondary,
                                  ),
                                ),
                              ),
                              ...(tasksInMilestone.length > 2
                                      ? tasksInMilestone.sublist(0, 2)
                                      : tasksInMilestone)
                                  .map(
                                (task) => Padding(
                                  padding:
                                      const EdgeInsets.symmetric(horizontal: 5),
                                  child: TaskCard(task: task),
                                ),
                              ),
                              if (tasksInMilestone.length > 2)
                                Expanded(
                                  child: Center(
                                    child: TextButton(
                                      onPressed: () {
                                        context.push(
                                          AllTasksView.routeName,
                                          extra: project,
                                        );
                                      },
                                      style: ButtonStyle(
                                        foregroundColor: WidgetStatePropertyAll(
                                          Theme.of(context)
                                              .colorScheme
                                              .onSecondary,
                                        ),
                                      ),
                                      child: const Text('View All'),
                                    ),
                                  ),
                                ),
                            ],
                          );
                        }),
                  ),
                );
              }),
              const SizedBox(
                width: defaultPadding,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
