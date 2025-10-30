import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:uuid/uuid.dart';
import '../models/expense.dart';

class ExpenseProvider with ChangeNotifier {
  late Box<Expense> _expenseBox;
  final Uuid _uuid = const Uuid();

  List<Expense> get expenses => _expenseBox.values.toList().reversed.toList();

  List<Expense> get recentExpenses {
    return _expenseBox.values
        .where((exp) => exp.date.isAfter(DateTime.now().subtract(const Duration(days: 7))))
        .toList();
  }

  Map<String, double> get groupedExpenses {
    final Map<String, double> grouped = {};
    for (var exp in recentExpenses) {
      final formattedDate = '${exp.date.day}/${exp.date.month}';
      if (!grouped.containsKey(formattedDate)) {
        grouped[formattedDate] = 0.0;
      }
      grouped[formattedDate] = grouped[formattedDate]! + exp.amount;
    }
    return grouped;
  }

  void initialize() async {
    _expenseBox = await Hive.openBox<Expense>('expenses');
    notifyListeners();
  }

  void addExpense(double amount, DateTime date, String category) async {
    final newExpense = Expense(
      id: _uuid.v4(),
      amount: amount,
      date: date,
      category: category,
    );
    await _expenseBox.put(newExpense.id, newExpense);
    notifyListeners();
  }

  void deleteExpense(String id) async {
    await _expenseBox.delete(id);
    notifyListeners();
  }
}