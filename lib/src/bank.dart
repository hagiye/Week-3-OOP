// Encapsulation: private state + controlled access
class BankAccount {
  final String owner;
  double _balance = 0; // private (file-scoped with underscore)

  BankAccount(this.owner, [double opening = 0]) {
    if (opening >= 0) _balance = opening;
  }

  // Read-only getter (no public setter)
  double get balance => _balance;

  // Controlled mutations with validation
  void deposit(double amount) {
    if (amount <= 0) throw ArgumentError('Deposit must be > 0');
    _balance += amount;
  }

  void withdraw(double amount) {
    if (amount <= 0) throw ArgumentError('Withdrawal must be > 0');
    if (amount > _balance) throw StateError('Insufficient funds');
    _balance -= amount;
  }

  @override
  String toString() =>
      'BankAccount(owner: $owner, balance: ${_balance.toStringAsFixed(2)})';
}

// Inheritance + overriding
class SavingsAccount extends BankAccount {
  final double interestRate; // e.g., 0.05 = 5%

  SavingsAccount(String owner, double opening, {this.interestRate = 0.03})
    : super(owner, opening);

  // Override: add a small withdrawal fee
  @override
  void withdraw(double amount) {
    const fee = 1.00;
    super.withdraw(amount + fee);
  }

  void applyAnnualInterest() {
    final interest = balance * interestRate;
    deposit(interest);
  }

  @override
  String toString() =>
      'SavingsAccount(owner: $owner, balance: ${balance.toStringAsFixed(2)}, rate: ${(interestRate * 100).toStringAsFixed(1)}%)';
}
