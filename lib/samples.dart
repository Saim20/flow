import 'package:third_eye/models/task.dart';
import 'package:third_eye/widgets/analysis_card.dart';
import 'package:third_eye/widgets/dashboard_card.dart';

List<Task> sampleTasks = [

  Task(
    name: 'Task 2',
    assignees: [],
    completed: false,
    deadline: DateTime.now(),
    description: 'Task 2 description',
    milestone: 'asasd',
    projectId: 'Xd3LNZWNP6c53qpvxXCj',),

  
];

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