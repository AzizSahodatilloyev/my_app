import 'package:hive/hive.dart';

part 'card_model.g.dart';

@HiveType(typeId: 0)
class Expenses {
  @HiveField(0)
  final String category;
  @HiveField(1)
  final String date;
  @HiveField(2)
  final double amount;
  @HiveField(3)
  final int id;

  Expenses({
    required this.category,
    required this.date,
    required this.amount,
    required this.id,
  });

  factory Expenses.fromJson(Map<String, dynamic> json) {
    return Expenses(
      category: json['category'] ?? '',
      date: json['date'] ?? '',
      amount: double.tryParse(json['amount']) ?? 0,
      id: int.tryParse(json['id']) ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {'category': category, 'date': date, 'amount': amount, 'id': id};
  }
}
