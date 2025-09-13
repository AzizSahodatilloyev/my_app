import 'package:flutter/material.dart';
// import 'package:hive/hive.dart';
import 'package:my_app/pages/addexpense_page.dart';
import 'package:my_app/repositories/expenses_repo.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddexpensePage()),
          );
          if (result != null) {
            setState(() {});
          }
        },
        backgroundColor: Color(0xFF008080),
        child: Icon(Icons.add, color: Colors.white, size: 35),
      ),
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text(
          'Expense Tracker',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(
              Icons.filter_alt_outlined,
              size: 30,
              color: Color(0xFF008080),
            ),
          ),
        ],
      ),
      body: FutureBuilder(
        future: ExpensesRepo().getExpenses(),
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            final expenses = snapshot.data!;
            final double total = expenses.fold(
              0,
              (sum, item) => sum + item.amount,
            );
            return Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                spacing: 16,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: double.infinity,
                    height: 200,
                    alignment: Alignment.center,
                    padding: EdgeInsets.all(32),
                    decoration: BoxDecoration(
                      color: Color(0xFF008080),
                      borderRadius: BorderRadius.all(Radius.circular(24)),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Text(
                          'Total Spent This Month',
                          style: TextStyle(
                            fontSize: 24,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          '\$${total.toStringAsFixed(2)}',
                          style: TextStyle(
                            fontSize: 48,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    'Expense List',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  Expanded(
                    child: ListView.builder(
                      itemCount: snapshot.data!.length,
                      itemBuilder: (context, index) {
                        final expense = snapshot.data![index];
                        return Card(
                          shadowColor: Color(0xFF008080),
                          elevation: 4,
                          child: ListTile(
                            onLongPress: () async {
                              showDialog(
                                context: context,
                                builder: (context) {
                                  return AlertDialog.adaptive(
                                    title: Text(
                                      'Do you want to delete the expense?',
                                    ),
                                    actions: [
                                      TextButton(
                                        onPressed: () {
                                          setState(() {
                                            Navigator.pop(context);
                                          });
                                        },
                                        child: Text('No'),
                                      ),
                                      TextButton(
                                        onPressed: () async {
                                          await ExpensesRepo().deleteExpense(
                                            expense.id.toString(),
                                          );
                                          setState(() {
                                            expenses.removeWhere(
                                              (e) => e.id == expense.id,
                                            );
                                            Navigator.pop(context);
                                          });
                                        },
                                        child: Text('Yes'),
                                      ),
                                    ],
                                  );
                                },
                              );
                              
                            },
                            leading: IconButton(
                              onPressed: () {},
                              icon: Icon(Icons.edit, color: Color(0xFF008080)),
                            ),
                            title: Text(
                              expense.category,
                              style: TextStyle(
                                fontSize: 20,
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            subtitle: Text(expense.date),
                            trailing: Text(
                              '\$${expense.amount.toDouble().toString()}',
                              style: TextStyle(fontSize: 20),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            );
          } else if (snapshot.hasError) {
            return Center(
              child: Text(
                'Error: ${snapshot.error}',
                style: TextStyle(color: Colors.red),
              ),
            );
          } else {
            return Center(child: CircularProgressIndicator.adaptive());
          }
        },
      ),
    );
  }
}
