import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:fl_chart/fl_chart.dart';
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
  
  locale: DevicePreview.locale(context), 
  builder: DevicePreview.appBuilder,
  title: 'SpendWise',
  theme: ThemeData(
    primarySwatch: Colors.indigo,
    useMaterial3: true,
  ),
  home: const MyHomePage(),
);
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  List<Expense> _userExpenses = [];
  String _searchQuery = "";

  @override
  void initState() {
    super.initState();
    _loadData(); 
  }

  
  Future<void> _loadData() async {
    final prefs = await SharedPreferences.getInstance();
    final String? savedData = prefs.getString('expenses');
    if (savedData != null) {
      final List<dynamic> decodedData = jsonDecode(savedData);
      setState(() {
        _userExpenses = decodedData.map((item) => Expense.fromJson(item)).toList();
      });
    }
  }

  Future<void> _saveData() async {
    final prefs = await SharedPreferences.getInstance();
    final String encodedData = jsonEncode(_userExpenses.map((e) => e.toJson()).toList());
    await prefs.setString('expenses', encodedData);
  }

  
  List<Expense> get _filteredExpenses {
    if (_searchQuery.isEmpty) return _userExpenses;
    return _userExpenses.where((tx) => 
      tx.title.toLowerCase().contains(_searchQuery.toLowerCase())).toList();
  }

  void _addNewExpense(String title, double amount, DateTime chosenDate, Category category) {
    final newExp = Expense(
      title: title,
      amount: amount,
      date: chosenDate,
      category: category,
      id: DateTime.now().toString(),
    );
    setState(() {
      _userExpenses.add(newExp);
    });
    _saveData();
  }

  void _deleteExpense(String id) {
    setState(() {
      _userExpenses.removeWhere((tx) => tx.id == id);
    });
    _saveData();
  }

  double get _totalSpending => _userExpenses.fold(0, (sum, item) => sum + item.amount);

  
  List<PieChartSectionData> _getChartSections() {
    return Category.values.map((cat) {
      final catTotal = _userExpenses
          .where((e) => e.category == cat)
          .fold(0.0, (sum, item) => sum + item.amount);
      if (catTotal == 0) return PieChartSectionData(showTitle: false, value: 0);

      return PieChartSectionData(
        color: Colors.primaries[cat.index % Colors.primaries.length],
        value: catTotal,
        title: '${(catTotal / (_totalSpending == 0 ? 1 : _totalSpending) * 100).toStringAsFixed(0)}%',
        radius: 50,
        titleStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.white),
      );
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('SpendWise'), centerTitle: true),
      body: Column(
        children: [
          
          if (_userExpenses.isNotEmpty)
            Container(
              height: 180,
              padding: const EdgeInsets.symmetric(vertical: 20),
              child: PieChart(PieChartData(sections: _getChartSections())),
            ),

          
          Card(
            margin: const EdgeInsets.all(15),
            color: Colors.indigo.shade50,
            child: Padding(
              padding: const EdgeInsets.all(15),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Total:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  Text('${_totalSpending.toStringAsFixed(2)} ₺', 
                       style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.indigo)),
                ],
              ),
            ),
          ),

          
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: TextField(
              decoration: const InputDecoration(
                hintText: 'Search for Expenses...',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: (val) => setState(() => _searchQuery = val),
            ),
          ),

          
          Expanded(
            child: _filteredExpenses.isEmpty
                ? const Center(child: Text('No matching data found.'))
                : ListView.builder(
                    itemCount: _filteredExpenses.length,
                    itemBuilder: (ctx, index) {
                      final tx = _filteredExpenses[index];
                      return ListTile(
                        leading: CircleAvatar(child: Icon(categoryIcons[tx.category])),
                        title: Text(tx.title),
                        subtitle: Text('${tx.date.day}/${tx.date.month}/${tx.date.year}'),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text('${tx.amount} ₺', style: const TextStyle(fontWeight: FontWeight.bold)),
                            IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () => _deleteExpense(tx.id),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () => showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          builder: (_) => NewExpense(_addNewExpense),
        ),
      ),
    );
  }
}