import 'src/animals.dart';
import 'src/bank.dart';
import 'src/shapes.dart';

void main() {
  print('=== OOP Demo: Abstraction + Inheritance + Polymorphism ===');

  // Polymorphism via abstract Animal.speak()
  final animals = <Animal>[Dog('Kush'), Cat('Luna'), Parrot('Momo')];
  for (final a in animals) {
    print('${a.info()} => ${a.speak()}');
  }

  print('\n=== Encapsulation Demo (BankAccount) ===');
  final acct = BankAccount('Hagernesh', 200);
  print(acct);
  acct.deposit(50);
  print('After deposit: $acct');
  try {
    acct.withdraw(500); // should throw
  } catch (e) {
    print('Withdraw error: $e');
  }
  acct.withdraw(100);
  print('After valid withdrawal: $acct');

  print('\n=== Inheritance/Override Demo (SavingsAccount) ===');
  final saver = SavingsAccount('AUCitizen', 300, interestRate: 0.05);
  print(saver);
  saver.withdraw(50); // has a small fee (override)
  print('After withdrawal (with fee): $saver');
  saver.applyAnnualInterest();
  print('After annual interest: $saver');

  print('\n=== Abstraction + Polymorphism (Shapes) ===');
  final shapes = <Shape>[Circle(10), Rectangle(4, 7)];
  for (final s in shapes) {
    print('${s.runtimeType} area = ${s.area().toStringAsFixed(2)}');
  }
}
