import 'animal.dart';

class Lion extends Animal {
  // How big the lion's mane is (in centimeters)
  double _maneSize;

  // Create a new lion with a name and mane size
  Lion(String name, double maneSize)
      : _maneSize = maneSize,
        super(name) {
    if (maneSize < 0) {
      throw ArgumentError('Mane size cannot be negative');
    }
  }

  // Get the mane size
  double get maneSize => _maneSize;

  // Set the mane size (with validation)
  set maneSize(double value) {
    if (value < 0) {
      throw ArgumentError('Mane size cannot be negative');
    }
    _maneSize = value;
  }

  // Lions roar!
  @override
  void makeSound() {
    print('${getName()} roars: ROAR!!!');
  }
}
