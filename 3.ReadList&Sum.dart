import 'dart:io';

void main()
{
  List<double> expenses=[];
  print("Enter expenses (Type 'done' to finish):");

  while (true)
  {
    String? input = stdin.readLineSync();
    if (input=='done') break;

    try {
      double expense = double.parse(input!);
      expenses.add(expense);
    } catch (e)
    {
      print("Invalid input. Please enter a number or 'done'.");
    }
  }

  double total = expenses.reduce((a,b)=> a+b);
  print("Total expenses: \$${total.toStringAsFixed(2)}");
}