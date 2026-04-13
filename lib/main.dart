import 'package:flutter/material.dart';
import './models/expense.dart';
import './widgets/new_expense.dart';
import 'package:device_preview/device_preview.dart';

void main() => runApp(
  DevicePreview(
    enabled: true,
    builder: (context) => const SpendWiseApp(),
  ),
);

class SpendWiseApp extends StatelessWidget {
  const SpendWiseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SpendWise',
      theme: ThemeData(primarySwatch: Colors.indigo, useMaterial3: true),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<Expense> _userExpenses = [];

 
  double get _totalSpending {
    return _userExpenses.fold(0.0, (sum, item) => sum + item.amount);
  }

  void _addNewExpense(String title, double amount, DateTime chosenDate, Category category) {
  final newExp = Expense(
    title: title,
    amount: amount,
    date: chosenDate,
    category: category, // Kategori eklendi
    id: DateTime.now().toString(),
  );
  setState(() => _userExpenses.add(newExp));
}

  
  void _deleteExpense(String id) {
    setState(() {
      _userExpenses.removeWhere((tx) => tx.id == id);
    });
  }

  void _startAddNewExpense(BuildContext ctx) {
    showModalBottomSheet(
      context: ctx,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => NewExpense(_addNewExpense),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.indigo,
        title: const Text('SpendWise', style: TextStyle(color: Colors.white)),
      ),
      body: Column(
        children: [
          
          Card(
  margin: const EdgeInsets.all(15),
  color: Colors.indigo.shade50,
  child: Padding(
    padding: const EdgeInsets.all(15),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text('Total Spending:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        
        Text('${_totalSpending.toStringAsFixed(2)} ₺', 
             style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.indigo)),
      ],
    ),
  ),
),
          Expanded(
  child: _userExpenses.isEmpty
      ? const Center(
          child: Text(
            'No spending yet. Press the + button to add!',
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),
        )
      : ListView.builder(
          itemCount: _userExpenses.length,
          itemBuilder: (ctx, index) {
            final tx = _userExpenses[index];
            return Card(
              elevation: 3, 
              margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 6),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12), 
              ),
              child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Colors.indigo.shade100,
                    
                    child: Icon(categoryIcons[tx.category], color: Colors.indigo),
                  ),
                  title: Text(tx.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text('${tx.category.name.toUpperCase()} • ${tx.date.day}/${tx.date.month}/${tx.date.year}'),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('${tx.amount.toStringAsFixed(2)} ₺', 
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      IconButton(
                        icon: const Icon(Icons.delete_outline, color: Colors.red),
                        onPressed: () => _deleteExpense(tx.id),
                      ),
                    ],
                  ),
                ),
            );
          },
        ),
      ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _startAddNewExpense(context),
        child: const Icon(Icons.add),
      ),
    );
  }
}