import 'package:expense_manager/models/expense.dart';
import 'package:flutter/material.dart';

class EditExpenseScreen extends StatelessWidget {
  final Expense expense;

  EditExpenseScreen({required this.expense});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Edit Expense'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: TextEditingController(text: expense.payee),
              decoration: InputDecoration(labelText: 'Payee'),
            ),
            TextField(
              controller: TextEditingController(text: expense.amount.toString()),
              decoration: InputDecoration(labelText: 'Amount'),
              keyboardType: TextInputType.number,
            ),
            // Add more fields for category, date, etc.
            ElevatedButton(
              onPressed: () {
                // Implement save logic here
              },
              child: Text('Save'),
            ),
          ],
        ),
      ),
    );
  }
}