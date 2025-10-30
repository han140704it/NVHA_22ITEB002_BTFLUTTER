import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../providers/expense_provider.dart';
import '../widgets/expense_chart.dart';

class ExpenseListScreen extends StatelessWidget {
  const ExpenseListScreen({super.key});

  void _showAddExpenseSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (BuildContext ctx) => SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(ctx).viewInsets.bottom,
          ),
          child: const NewExpenseForm(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Expense Tracker'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => _showAddExpenseSheet(context),
          ),
        ],
      ),
      body: Consumer<ExpenseProvider>(
        builder: (context, expenseProvider, child) {
          return Column(
            children: <Widget>[
              const ExpenseChart(),
              Expanded(
                child: expenseProvider.expenses.isEmpty
                    ? const Center(child: Text('Chưa có chi tiêu nào.'))
                    : ListView.builder(
                  itemCount: expenseProvider.expenses.length,
                  itemBuilder: (ctx, index) {
                    final expense = expenseProvider.expenses[index];
                    return Dismissible(
                      key: ValueKey(expense.id),
                      direction: DismissDirection.endToStart,
                      background: Container(
                        color: Colors.red,
                        alignment: Alignment.centerRight,
                        padding: const EdgeInsets.only(right: 20),
                        child: const Icon(Icons.delete, color: Colors.white),
                      ),
                      onDismissed: (direction) {
                        expenseProvider.deleteExpense(expense.id);
                      },
                      child: ListTile(
                        leading: CircleAvatar(
                          radius: 30,
                          child: Text('\$${expense.amount.toStringAsFixed(0)}'),
                        ),
                        title: Text(expense.category, style: const TextStyle(fontWeight: FontWeight.bold)),
                        subtitle: Text(DateFormat.yMd().format(expense.date)),
                        trailing: Text('\$${expense.amount.toStringAsFixed(2)}'),
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddExpenseSheet(context),
        child: const Icon(Icons.add),
      ),
    );
  }
}

class NewExpenseForm extends StatefulWidget {
  const NewExpenseForm({super.key});

  @override
  State<NewExpenseForm> createState() => _NewExpenseFormState();
}

class _NewExpenseFormState extends State<NewExpenseForm> {
  final _amountController = TextEditingController();
  final _categoryController = TextEditingController();
  DateTime _selectedDate = DateTime.now();

  void _presentDatePicker() async {
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now().subtract(const Duration(days: 365)),
      lastDate: DateTime.now(),
    );
    if (pickedDate != null) {
      setState(() {
        _selectedDate = pickedDate;
      });
    }
  }

  void _submitData() {
    final enteredAmount = double.tryParse(_amountController.text);
    final isAmountInvalid = enteredAmount == null || enteredAmount <= 0;
    final enteredCategory = _categoryController.text;

    if (isAmountInvalid || enteredCategory.isEmpty) {
      return;
    }

    Provider.of<ExpenseProvider>(context, listen: false).addExpense(
      enteredAmount,
      _selectedDate,
      enteredCategory,
    );

    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5,
      child: Container(
        padding: const EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: <Widget>[
            TextField(
              decoration: const InputDecoration(labelText: 'Số tiền'),
              controller: _amountController,
              keyboardType: TextInputType.number,
            ),
            TextField(
              decoration: const InputDecoration(labelText: 'Danh mục'),
              controller: _categoryController,
              onSubmitted: (_) => _submitData(),
            ),
            SizedBox(
              height: 70,
              child: Row(
                children: <Widget>[
                  Text(
                    DateFormat.yMd().format(_selectedDate),
                  ),
                  TextButton(
                    onPressed: _presentDatePicker,
                    child: const Text('Chọn ngày', style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            ),
            ElevatedButton(
              onPressed: _submitData,
              child: const Text('Thêm chi tiêu'),
            ),
          ],
        ),
      ),
    );
  }
}