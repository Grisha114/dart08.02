import 'dart:io';
import 'dart:math';

void main() {
  while (true) {
    try {
      print('\nВведи первое число:');
      String input1 = stdin.readLineSync() ?? '';
      
      if (input1.toLowerCase() == 'выход') {
        print('Программа завершена');
        break;
      }
      
      double num1 = double.parse(input1);
      
      print('Введи второе число:');
      String input2 = stdin.readLineSync() ?? '';
      double num2 = double.parse(input2);
      
      print('Выбери операцию (+, -, *, /, ~/, %, ^, ==, !=, >, <, >=, <=, &&, ||, !):');
      String op = stdin.readLineSync() ?? '';
      
      if (op == '+') {
        print('Результат: $num1 + $num2 = ${num1 + num2}');
      } else if (op == '-') {
        print('Результат: $num1 - $num2 = ${num1 - num2}');
      } else if (op == '*') {
        print('Результат: $num1 * $num2 = ${num1 * num2}');
      } else if (op == '/') {
        if (num2 == 0) {
          print('Ошибка: делить на ноль нельзя');
        } else {
          print('Результат: $num1 / $num2 = ${num1 / num2}');
        }
      } else if (op == '~/') {
        if (num2 == 0) {
          print('Ошибка: делить на ноль нельзя');
        } else {
          print('Результат: $num1 ~/ $num2 = ${num1 ~/ num2}');
        }
      } else if (op == '%') {
        if (num2 == 0) {
          print('Ошибка: делить на ноль нельзя');
        } else {
          print('Результат: $num1 % $num2 = ${num1 % num2}');
        }
      } else if (op == '^') {
        print('Результат: $num1 ^ $num2 = ${pow(num1, num2)}');
      } else if (op == '==') {
        print('Результат: $num1 == $num2 = ${num1 == num2}');
      } else if (op == '!=') {
        print('Результат: $num1 != $num2 = ${num1 != num2}');
      } else if (op == '>') {
        print('Результат: $num1 > $num2 = ${num1 > num2}');
      } else if (op == '<') {
        print('Результат: $num1 < $num2 = ${num1 < num2}');
      } else if (op == '>=') {
        print('Результат: $num1 >= $num2 = ${num1 >= num2}');
      } else if (op == '<=') {
        print('Результат: $num1 <= $num2 = ${num1 <= num2}');
      } else if (op == '&&') {
        bool val1 = num1 != 0;
        bool val2 = num2 != 0;
        print('Результат: $num1 && $num2 = ${val1 && val2}');
      } else if (op == '||') {
        bool val1 = num1 != 0;
        bool val2 = num2 != 0;
        print('Результат: $num1 || $num2 = ${val1 || val2}');
      } else if (op == '!') {
        bool val1 = num1 != 0;
        print('Результат: !$num1 = ${!val1}');
      } else {
        print('Ошибка: неизвестная операция');
      }
      
    } catch (e) {
      print('Ошибка: проверь правильность ввода');
    }
    
    print('=' * 40);
  }
}