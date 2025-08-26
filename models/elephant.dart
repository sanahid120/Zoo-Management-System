import 'animal.dart';

class Elephant extends Animal {
  double _trunkLength;

  Elephant(String name, double trunkLength)
      : _trunkLength = trunkLength,
        super(name) {
    if (trunkLength < 0) {
      throw ArgumentError('Trunk length cannot be negative');
    }
  }

  double get trunkLength => _trunkLength;

  set trunkLength(double value) {
    if (value < 0) {
      throw ArgumentError('Trunk length cannot be negative');
    }
    _trunkLength = value;
  }

  @override
  void makeSound() {
    print('${getName()} trumpets: Yahooo!!!');
  }
}
