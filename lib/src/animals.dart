// Abstraction: contract + shared behavior
abstract class Animal {
  final String name;
  Animal(this.name);

  // Abstract method to be implemented by subclasses
  String speak();

  // Shared concrete method
  String info() => '$runtimeType(name: $name)';
}

// Inheritance + Polymorphism (method overriding)
class Dog extends Animal {
  Dog(String name) : super(name);
  @override
  String speak() => 'Woof! I am $name.';
}

class Cat extends Animal {
  Cat(String name) : super(name);
  @override
  String speak() => 'Meow! I am $name.';
}

class Parrot extends Animal {
  Parrot(String name) : super(name);
  @override
  String speak() => 'Squawk! Hello, I am $name.';
}
