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
  Category.other: Icons.more_horiz, // Diğer harcamalar için üç nokta ikonu
};

class Expense {
  final String id;
  final String title;
  final double amount;
  final DateTime date;
  final Category category; // Kategori eklendi

  Expense({
    required this.id,
    required this.title,
    required this.amount,
    required this.date,
    required this.category,
  });
}