import 'package:expense_tracker_app/widgets/new_expense.dart';
import 'package:flutter/material.dart';
import 'package:expense_tracker_app/widgets/expenses_list.dart';
import 'package:expense_tracker_app/models/expense.dart';


class Expenses extends StatefulWidget{
  const Expenses({super.key});
  @override
  State<Expenses> createState() {
  return _ExpensesState();
  }
}

class _ExpensesState extends State<Expenses>{

  final List<Expense> _registeredExpenses = [
    Expense(title: 'Flutter Course', 
    amount: 19.99, 
    date: DateTime.now(),
    category: Category.work,
    ),
    Expense(title: 'Cinema', 
    amount: 15.69, 
    date: DateTime.now(),
    category: Category.leisure,
    ),
  ];

  void _openAddExpense() {
    showModalBottomSheet(context: context, builder: (ctx) => SizedBox(child: NewExpense())
    );
  }
  
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Scaffold(
        appBar: AppBar(
          title: Text('My ExpenseTracker'),
          actions: [
           Padding(
             padding: const EdgeInsets.only(right: 20),
             child: IconButton(
              onPressed: _openAddExpense,
              icon: Icon(Icons.add),),
          
           ),
          ],

        ),
        body: Column(
          children:[
            Text('The chart'),
          Expanded(
            child: ExpensesList(expenses: _registeredExpenses), 
            ),  
          ],
        ),),
    );
    

    
  }
}