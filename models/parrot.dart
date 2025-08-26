import 'animal.dart';

class Parrot extends Animal {
  int _vocabularySize;

  Parrot(String name, int vocabularySize)
      : _vocabularySize = vocabularySize,
        super(name) {
    if (vocabularySize < 0) {
      throw ArgumentError('Vocabulary size cannot be negative');
    }
  }

  int get vocabularySize => _vocabularySize;

  set vocabularySize(int value) {
    if (value < 0) {
      throw ArgumentError('Vocabulary size cannot be negative');
    }
    _vocabularySize = value;
  }

  @override
  void makeSound() {
    print('${getName()} chirps: Mina! Mina!');
  }
}
