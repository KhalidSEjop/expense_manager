import 'package:collection/collection.dart';
import 'package:expense_manager/screens/add_expense_screen.dart';
import 'package:expense_manager/screens/edit_expense_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/expense.dart';
import '../providers/expense_provider.dart';
//import 'edit_expense_screen.dart';

class HomeScreen extends StatelessWidget {
  
  @override
  Widget build(BuildContext context) {
    final expenseProvider = Provider.of<ExpenseProvider>(context);
    final groupedExpenses = groupBy(expenseProvider.expenses, (expense) => expense.categoryId);

    return DefaultTabController(
      length: 2,
      child : Scaffold(
      appBar: AppBar(
        title: Text('Expense List'),
        backgroundColor: Colors.blueAccent,
        bottom: const TabBar(tabs: [
          Tab(text: 'حسب الوقت',),
          Tab(text: 'حسب التصنيف',)
        ],
      ),
      ),

      drawer: Drawer(
          child: ListView(
            children: [
             DrawerHeader(child: Text('القائمة الرئيسية'), 
              decoration: BoxDecoration(
                color: Colors.blueAccent ,
              ),
              ),
              ListTile(
                leading: const Icon(Icons.folder),
                title: const Text('التصنيفات التي تم انشاؤها'),
                onTap: () => Navigator.pushNamed(context, '/manage_categories'),
              ),
              ListTile(
                leading: const Icon(Icons.assignment),
                title: const Text(' ادارة الوسوم'),
                onTap: () => Navigator.pushNamed(context, '/manage_tags'),
              ),
            ],
          ),
        ),


      body: Consumer<ExpenseProvider>(
        builder: (context, provider, child) {
          return ListView.builder(
            itemCount: provider.expenses.length,
            itemBuilder: (context, index) {
              final expense = provider.expenses[index];
              return ListTile(
                title: Text('${expense.payee} - ${expense.amount}'),
                subtitle: Text('Category: ${expense.categoryId} - Date: ${expense.date.toIso8601String()}'),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => EditExpenseScreen(expense: expense),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => AddExpenseScreen(),
            ),
          );
        },
        child:  const Icon(Icons.add),
        tooltip: 'Add Expense',
      ),
    ),
    );
  }
}
