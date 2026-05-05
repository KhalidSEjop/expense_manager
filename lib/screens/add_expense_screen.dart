import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/expense.dart';
import '../providers/expense_provider.dart';

class AddExpenseScreen extends StatefulWidget {
 const AddExpenseScreen({Key? key}) : super(key: key);

  @override
  // ignore: library_private_types_in_public_api
  _AddExpenseScreenState createState() => _AddExpenseScreenState();
}

class _AddExpenseScreenState extends State<AddExpenseScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _amountController = TextEditingController();
  String? _selectedCategoryId;
  final TextEditingController _payeeController = TextEditingController();
  final TextEditingController _noteController = TextEditingController();
  DateTime _selectedDate = DateTime.now();
  String? _selectedTag;

void _saveForm() {
  if (_formKey.currentState!.validate()) { //
    _formKey.currentState!.save(); //
    
    final newExpense = Expense(
      id: DateTime.now().toString(), // معرف فريد بسيط
      amount: double.parse(_amountController.text),
      categoryId: _selectedCategoryId!,
      payee: _payeeController.text,
      note: _noteController.text,
      date: _selectedDate,
      tag: _selectedTag!,
    );

    // إضافة المصروف عبر العقل المدبر
    Provider.of<ExpenseProvider>(context, listen: false).addExpense(newExpense);
    
    Navigator.pop(context); // العودة للشاشة السابقة بعد الحفظ
  }
}

@override
Widget build(BuildContext context) {
  final provider = Provider.of<ExpenseProvider>(context); //
  return Scaffold(
    appBar: AppBar(
      title: Text('Add Expense'),
    ),
    body: Padding(
      padding: const EdgeInsets.all(16.0),
      child:Form(
        key: _formKey,
        child: ListView(
          children: [
            TextFormField(
              controller: _amountController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: 'Amount'),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter an amount';
                }
                if (double.tryParse(value) == null) {
                  return 'Please enter a valid number';
                }
                return null;
              },
            ),
            DropdownButtonFormField<String>(
              decoration: InputDecoration(labelText: 'Category'),
              items: provider.categories.map((c) {
                return DropdownMenuItem(value: c.id, child: Text(c.name));
              }).toList(),
              onChanged: (value) {
                setState(() {
                  _selectedCategoryId = value;
                });
              },
              validator: (value) => value == null ? 'Please select a category' : null,
            ),

            DropdownButtonFormField<String>(
              decoration: InputDecoration(labelText: 'Tag'),
              items: provider.tags.map((t) {
                return DropdownMenuItem(value: t.id, child: Text(t.name));
              }).toList(),
              onChanged: (value) {
                setState(() {
                  _selectedTag = value;
                });
              },
              validator: (value) => value == null ? 'Please select a tag' : null,
            ),

            TextFormField(
              controller: _payeeController,
              decoration: InputDecoration(labelText: 'Payee'),
            ),
            TextFormField(
              controller: _noteController,
              decoration: InputDecoration(labelText: 'Note'),
            ),
            // Date picker and tag input can be added similarly
            ElevatedButton(
              onPressed: () => _saveForm(),
              child: Text('Save Expense'),
            ),
          ],
        )
      ),
    ),
    
  );
}

void _saveExpense(BuildContext context) {
  final expense = Expense(
    id: DateTime.now().millisecondsSinceEpoch.toString(),
    amount: double.parse(_amountController.text),
    categoryId: _selectedCategoryId!,
    payee: _payeeController.text,
    note: _noteController.text,
    date: DateTime.now(),
    tag: _selectedTag!,
  );
  Provider.of<ExpenseProvider>(context, listen: false).addExpense(expense);
  Navigator.pop(context);
}

@override
void dispose() {
  _amountController.dispose();
  _selectedCategoryId = null;
  _payeeController.dispose();
  _noteController.dispose();
  _selectedDate = DateTime.now();
  _selectedTag = null;
  super.dispose();
}
}