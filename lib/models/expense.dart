import 'package:flutter/material.dart';

enum Category { food, transport, leisure, work, health, housing, bills, shopping, other }

const categoryIcons = {
  Category.food: Icons.restaurant,
  Category.transport: Icons.directions_bus,
  Category.leisure: Icons.movie,
  Category.work: Icons.work,
  Category.health: Icons.medical_services,
  Category.housing: Icons.home,
  Category.bills: Icons.receipt_long,
  Category.shopping: Icons.shopping_bag,
  Category.other: Icons.more_horiz,
};

class Expense {
  final String id;
  final String title;
  final double amount;
  final DateTime date;
  final Category category;

  Expense({
    required this.id,
    required this.title,
    required this.amount,
    required this.date,
    required this.category,
  });

  // JSON'a çevirme (Kaydetmek için)
  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'amount': amount,
    'date': date.toIso8601String(),
    'category': category.index,
  };

  // JSON'dan nesneye çevirme (Okumak için)
  factory Expense.fromJson(Map<String, dynamic> json) => Expense(
    id: json['id'],
    title: json['title'],
    amount: json['amount'],
    date: DateTime.parse(json['date']),
    category: Category.values[json['category']],
  );
}