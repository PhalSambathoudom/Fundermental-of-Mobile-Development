import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:w10_list_view/data/expense_data.dart';
import 'package:w10_list_view/models/expense.dart';

// Formats a date like 6/14/2026 (Activity 3).
final dateFormatter = DateFormat.yMd();

// One icon per category (Activity 3).
const Map<Category, IconData> categoryIcons = {
  Category.food: Icons.food_bank,
  Category.travel: Icons.flight_takeoff,
  Category.leisure: Icons.piano,
  Category.work: Icons.laptop,
};

// STATEFUL: the state is the list of expenses.
class ExpenseScreen extends StatefulWidget {
  const ExpenseScreen({super.key});

  @override
  State<ExpenseScreen> createState() => _ExpenseScreenState();
}

class _ExpenseScreenState extends State<ExpenseScreen> {
  final List<Expense> _allExpenses = [...expenseData];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue.shade100,
      appBar: AppBar(
        title: const Text('Ronan-The-Best Expenses App'),
        backgroundColor: Colors.blue,
        actions: [IconButton(icon: const Icon(Icons.add), onPressed: () {})],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _allExpenses.length,
        itemBuilder: (context, index) {
          return ExpenseCard(expense: _allExpenses[index]);
        },
      ),
    );
  }
}

class ExpenseCard extends StatelessWidget {
  const ExpenseCard({super.key, required this.expense});

  final Expense expense;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      child: ListTile(
        leading: Icon(categoryIcons[expense.category]),
        title: Text(expense.title),
        subtitle: Text(dateFormatter.format(expense.date)),
        trailing: Text('${expense.amount.toStringAsFixed(2)} \$'),
      ),
    );
  }
}
