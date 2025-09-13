import 'package:flutter/material.dart';
import 'package:my_app/models/card_model.dart';
import 'package:my_app/repositories/expenses_repo.dart';

class AddexpensePage extends StatefulWidget {
  const AddexpensePage({super.key});

  @override
  State<AddexpensePage> createState() => _AddexpensePageState();
}

class _AddexpensePageState extends State<AddexpensePage> {
  final dateController = TextEditingController();
  final amountController = TextEditingController();
  final categoryController = TextEditingController();
  String selectedCategory = 'Entertainment';
  bool isLoading = false;

  Future<void> _addExpense() async {
    setState(() {
      isLoading = true;
    });
    try {
      final expense = Expenses(
        category: selectedCategory,
        date: dateController.text,
        amount: double.tryParse(amountController.text) ?? 0,
        id: 1,
      );

      await ExpensesRepo().addExpense(expense);
    } catch (e) {
      print(e);
    }
    setState(() {
      isLoading = false;
    });
    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        automaticallyImplyLeading: false,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.chevron_left, size: 30, color: Colors.black),
        ),
        title: Text(
          'Add Expense',
          style: TextStyle(
            color: Colors.black,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          spacing: 18,
          children: [
            Container(
              width: double.infinity,
              height: 400,
              padding: EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Color(0xFFF7F3FA),
                boxShadow: [BoxShadow(color: Color(0xFF008080), blurRadius: 4)],

                borderRadius: BorderRadius.all(Radius.circular(16)),
              ),
              child: Column(
                spacing: 16,
                children: [
                  TextField(
                    controller: dateController,
                    onTapOutside: (event) => FocusScope.of(context).unfocus(),
                    decoration: InputDecoration(
                      labelText: 'Date: ',
                      labelStyle: TextStyle(color: Colors.black, fontSize: 16),
                      border: UnderlineInputBorder(),
                      enabledBorder: UnderlineInputBorder(
                        borderSide: BorderSide(
                          color: Colors.grey.shade400,
                          width: 2,
                        ),
                      ),
                      focusedBorder: UnderlineInputBorder(
                        borderSide: BorderSide(
                          color: Color(0xFF008080),
                          width: 3,
                        ),
                      ),
                      hintText: 'Date   (ex. June 04)',
                      hintStyle: TextStyle(fontSize: 14),
                    ),
                  ),
                  TextField(
                    controller: amountController,
                    onTapOutside: (event) => FocusScope.of(context).unfocus(),
                    decoration: InputDecoration(
                      labelText: 'Amount: ',
                      labelStyle: TextStyle(color: Colors.black, fontSize: 16),
                      border: UnderlineInputBorder(),
                      enabledBorder: UnderlineInputBorder(
                        borderSide: BorderSide(
                          color: Colors.grey.shade400,
                          width: 2,
                        ),
                      ),
                      focusedBorder: UnderlineInputBorder(
                        borderSide: BorderSide(
                          color: Color(0xFF008080),
                          width: 3,
                        ),
                      ),
                      hintText: 'Amount  (ex. \$1.700.50)',
                      hintStyle: TextStyle(fontSize: 14),
                    ),
                  ),
                  TextField(
                    controller: categoryController,
                    readOnly: true,
                    onTapOutside: (event) => FocusScope.of(context).unfocus(),
                    decoration: InputDecoration(
                      labelText: 'Category: ',
                      labelStyle: TextStyle(color: Colors.black, fontSize: 16),
                      suffixIcon: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          value: selectedCategory,
                          items:
                              [
                                'Entertainment',
                                'Family',
                                'Groceries',
                                'Personal',
                                'Transportation',
                              ].map((String value) {
                                return DropdownMenuItem<String>(
                                  value: value,
                                  child: Text(value),
                                );
                              }).toList(),
                          onChanged: (String? newValue) {
                            setState(() {
                              selectedCategory = newValue!;
                            });
                          },
                          icon: Icon(Icons.arrow_drop_down),
                        ),
                      ),
                      border: UnderlineInputBorder(),
                      enabledBorder: UnderlineInputBorder(
                        borderSide: BorderSide(
                          color: Colors.grey.shade400,
                          width: 2,
                        ),
                      ),
                      focusedBorder: UnderlineInputBorder(
                        borderSide: BorderSide(
                          color: Color(0xFF008080),
                          width: 3,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            ElevatedButton(
              onPressed: () {
                _addExpense();
              },
              style: ElevatedButton.styleFrom(
                minimumSize: Size(10, 10),
                fixedSize: Size(370, 75),
                backgroundColor: Color(0xFF008080),
                alignment: Alignment.center,
                elevation: 4,
                shadowColor: Color(0xFF008080),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.all(Radius.circular(16)),
                ),
              ),
              child: Text(
                'Save',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
