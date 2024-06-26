import 'package:third_eye/src/models/member.dart';
import 'package:third_eye/src/models/project.dart';
import 'package:third_eye/src/models/task.dart';
import 'package:third_eye/src/widgets/analysis_card.dart';
import 'package:third_eye/src/widgets/dashboard_card.dart';

List<DashboardCard> sampleDashboardCards = [
  DashboardCard(
    title: 'Sales',
    targetText: 'Monthly Target Achieved',
    amount: 325000,
    date: DateTime.now(),
    monthlyTarget: 5000000,
    monthlyReached: 620000,
  ),
  DashboardCard(
    title: 'Expense',
    targetText: 'Monthly Budget Exhausted',
    amount: 50000,
    date: DateTime.now(),
    monthlyTarget: 800000,
    monthlyReached: 300000,
  ),
  DashboardCard(
    title: 'Cash Collection',
    targetText: 'Monthly Cash Collected',
    amount: 40000,
    date: DateTime.now(),
    monthlyTarget: 5000000,
    monthlyReached: 4000000,
  ),
  DashboardCard(
    title: 'Due Accrued',
    targetText: 'Monthly Due Accrued',
    amount: 75000,
    date: DateTime.now(),
    monthlyTarget: 600000,
    monthlyReached: 80000,
  ),
  DashboardCard(
    title: 'RM Inventory Stock',
    targetText: 'Monthly RM Purchased',
    amount: 4000,
    date: DateTime.now(),
    monthlyTarget: 200000,
    monthlyReached: 12000,
  ),
  DashboardCard(
    title: 'FG Inventory Stock',
    targetText: 'Monthly FG Delivered',
    amount: 6000,
    date: DateTime.now(),
    monthlyTarget: 600000,
    monthlyReached: 25000,
  )
];

List<AnalysisCard> sampleAnalysisCards = [
  AnalysisCard(
    title: "Liquidity",
    value: "1.27",
    type: AnalysisIndicatorType.good,
    dateTime: DateTime.now(),
  ),
  AnalysisCard(
    title: "Profitability",
    value: "15%",
    type: AnalysisIndicatorType.medium,
    dateTime: DateTime.now(),
  ),
  AnalysisCard(
    title: "Leverage",
    value: "50%",
    type: AnalysisIndicatorType.bad,
    dateTime: DateTime.now(),
  )
];

List<Member> sampleMembers = [
  Member(
    id: '1',
    name: 'John Doe',
    email: 'john@mgail.com',
  ),
  Member(
    id: '2',
    name: 'Jane Doe',
    email: 'jane@gmail.com',
  ),
  Member(
    id: '3',
    name: 'Alice Smith',
    email: 'alice@gmail.com',
  ),
  Member(
    id: '4',
    name: 'Bob Johnson',
    email: 'bob@gmail.com',
  ),
];

List<Task> sampleTasks = [
  Task(
    name: 'Task 1',
    assignees: sampleMembers,
    projectId: '1',
    completed: false,
    deadline: DateTime.now().add(const Duration(days: 1)),
    description:
        'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s.',
  ),
  Task(
    name: 'Task 2',
    assignees: sampleMembers.sublist(1, 3),
    projectId: '1',
    completed: false,
    deadline: DateTime.now().add(const Duration(days: 2)),
    description:
        'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s.',
  ),
  Task(
    name: 'Task 3',
    assignees: sampleMembers,
    projectId: '1',
    completed: false,
    deadline: DateTime.now().add(const Duration(days: 3)),
    description:
        'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s.',
  ),
  Task(
    name: 'Task 4',
    assignees: sampleMembers.sublist(2, 3),
    projectId: '1',
    completed: false,
    deadline: DateTime.now().add(const Duration(days: 4)),
    description:
        'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s.',
  ),
  Task(
    name: 'Task 5',
    assignees: sampleMembers.sublist(0, 2),
    projectId: '1',
    completed: false,
    deadline: DateTime.now().add(const Duration(days: 5)),
    description:
        'Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry\'s standard dummy text ever since the 1500s.',
  ),
];

List<Project> sampleProjects = [
  Project(
    id: '1',
    name: 'Project 1',
    lead: sampleMembers[0],
    employees: sampleMembers,
    description: 'Project 1 Description',
    tasks: sampleTasks,
  ),
  Project(
    id: '2',
    name: 'Project 2',
    lead: sampleMembers[1],
    employees: sampleMembers.sublist(1, 3),
    description: 'Project 2 Description',
    tasks: sampleTasks.sublist(1, 3),
  ),
  Project(
    id: '3',
    name: 'Project 3',
    lead: sampleMembers[2],
    employees: sampleMembers.sublist(2, 3),
    description: 'Project 3 Description',
    tasks: sampleTasks.sublist(2, 4),
  ),
  Project(
    id: '4',
    name: 'Project 4',
    lead: sampleMembers[3],
    employees: sampleMembers.sublist(0, 2),
    description: 'Project 4 Description',
    tasks: sampleTasks.sublist(3, 5),
  ),
];
