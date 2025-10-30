import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:provider/provider.dart';
import '../providers/expense_provider.dart';
import 'dart:math';

class ExpenseChart extends StatelessWidget {
  const ExpenseChart({super.key});

  @override
  Widget build(BuildContext context) {
    final expenseProvider = Provider.of<ExpenseProvider>(context);
    final groupedData = expenseProvider.groupedExpenses;

    final List<BarChartGroupData> chartGroups = [];
    final keys = groupedData.keys.toList();
    final totalSpending = groupedData.values.fold(0.0, (sum, item) => sum + item);
    final maxSpending = groupedData.values.isEmpty ? 0.0 : groupedData.values.reduce(max);

    for (int i = 0; i < keys.length; i++) {
      chartGroups.add(
        BarChartGroupData(
          x: i,
          barRods: [
            BarChartRodData(
              toY: groupedData[keys[i]]!,
              color: Theme.of(context).primaryColor,
              width: 16,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(6),
                topRight: Radius.circular(6),
              ),
            ),
          ],
        ),
      );
    }

    return Card(
      elevation: 6,
      margin: const EdgeInsets.all(20),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: SizedBox(
          height: 150,
          child: BarChart(
            BarChartData(
              maxY: maxSpending == 0 ? 1.0 : maxSpending * 1.1,
              titlesData: FlTitlesData(
                show: true,
                topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                bottomTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    getTitlesWidget: (value, meta) => Padding(
                      padding: const EdgeInsets.only(top: 8.0),
                      child: Text(keys[value.toInt()]),
                    ),
                  ),
                ),
                leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
              ),
              borderData: FlBorderData(show: false),
              barGroups: chartGroups,
              gridData: const FlGridData(show: false),
            ),
          ),
        ),
      ),
    );
  }
}