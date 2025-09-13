import 'dart:convert';

import 'package:hive/hive.dart';
import 'package:http/http.dart' as http;
import 'package:my_app/models/card_model.dart';

class ExpensesRepo {
  Future<List<Expenses>> getExpenses() async {
    Box boxExpenses = Hive.box('expenses');
    try {
      final response = await http.get(
        Uri.parse('https://6892d501c49d24bce86871e1.mockapi.io/expenses'),
        headers: {'Accept': 'application.json'},
      );

      final List data = jsonDecode(response.body);
      final List<Expenses> expenses = data
          .map((e) => Expenses.fromJson(e))
          .toList();
      await boxExpenses.put('expenses', expenses);

      return expenses;
    } catch (e) {
      if (boxExpenses.containsKey('expenses')) {
        return boxExpenses.get('expenses')!.cast<Expenses>();
      }
      print(e);
      throw 'Xatolik yuz berdi';
    }
  }

  Future<Expenses> addExpense(Expenses expense) async {
    try {
      final response = await http.post(
        Uri.parse('https://6892d501c49d24bce86871e1.mockapi.io/expenses'),
        headers: {
          'Accept': 'application/json',
          'Content_type': 'application/json',
        },
        body: {
          'category': expense.category,
          'date': expense.date,
          'amount': expense.amount.toString(),
          'id': '1',
        },
      );

      print(response.request?.headers);
      print(response.statusCode);
      if (response.statusCode == 200 || response.statusCode == 201) {
        final Map<String, dynamic> data = jsonDecode(response.body);
        final Expenses expense = Expenses.fromJson(data);

        return expense;
      }
      throw 'Xatolik yuz berdi';
    } catch (e) {
      print(e);
      rethrow;
    }
  }

  // Future<Expenses> updateExpense(Expenses expense) async {
  //   try {
  //     final response = await http.put(
  //       Uri.parse('https://6892d501c49d24bce86871e1.mockapi.io/expenses'),
  //       headers: {
  //         'Accept': 'application.json',
  //         'Content_type': 'application.json',
  //       },
  //       body: jsonEncode({
  //         'category': expense.category,
  //         'date': expense.date,
  //         'amount': expense.amount,
  //       }),
  //     );

  //     final Map<String, dynamic> data = jsonDecode(response.body);

  //     if (response.statusCode == 200 || response.statusCode == 201) {
  //       print(data);
  //       final Expenses expense = Expenses.fromJson(data);
  //       return expense;
  //     }
  //     print(response.statusCode);
  //     print('gettin expenes');
  //     throw 'Xatolik yuz berdi, $data';
  //   } catch (e) {
  //     print(e);
  //     rethrow;
  //   }
  // }

  Future<void> deleteExpense(String postId) async {
    try {
      final response = await http.delete(
        Uri.parse(
          'https://6892d501c49d24bce86871e1.mockapi.io/expenses/$postId',
        ),
        headers: {
          'Accept': 'application/json',
          'Content_type': 'application/json',
        },
      );
      if (response.statusCode < 200 || response.statusCode > 299) {
        throw 'Xatolik yuz berdi';
      }
    } catch (e) {
      rethrow;
    }
  }
}
