import 'dart:io';

abstract class Calculator {
  double number1;
  double number2;
  Calculator(this.number1, this.number2);
  double result();
}

class Add extends Calculator {
  Add(super.number1, super.number2);

  @override
  double result() {
    return number1 + number2;
  }
}

class Subtract extends Calculator {
  Subtract(super.number1, super.number2);

  @override
  double result() {
    return number1 - number2;
  }
}

class Multiply extends Calculator {
  Multiply(super.number1, super.number2);

  @override
  double result() {
    return number1 * number2;
  }
}

class Divide extends Calculator {
  Divide(super.number1, super.number2);

  @override
  double result() {
    if (number2 == 0) {
      print("Error: Division by zero");
    }
    return number1 / number2;
  }
}

void main() {
  //هنا عمليه الجمع
  // double A1 = double.parse(stdin.readLineSync()!);
  //الكود الفوق دا عمليه  ادخال في dart علشان اقدر اخلي المستخدم يقدر يجرب الكود
  // stdout.write لي معملناش برنت مان ..علشان ال print بتعمل سطر جديد احنا مش عيزين كدا
  stdout.write("Enter first number: ");
  double number1 = double.parse(stdin.readLineSync()!);
  stdout.write("Enter second number: ");
  double number2 = double.parse(stdin.readLineSync()!);
  print("Choose operation:");
  print("1. Add (+)");
  print("2. Subtract (-)");
  print("3. Multiply (*)");
  print("4. Divide (/)");
  stdout.write("Enter your choice (1-4): ");
  int choice = int.parse(stdin.readLineSync()!);

  Calculator calculator;

  switch (choice) {
    case 1:
      calculator = Add(number1, number2);
      break;
    case 2:
      calculator = Subtract(number1, number2);
      break;
    case 3:
      calculator = Multiply(number1, number2);
      break;
    case 4:
      calculator = Divide(number1, number2);
      break;
    default:
      print("Invalid choice!");
      return;
  }

  print("Result: ${calculator.result()}");
}
