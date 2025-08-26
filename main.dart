import 'models/animal.dart';
import 'models/lion.dart';
import 'models/elephant.dart';
import 'models/parrot.dart';

void main() {
  List<Animal> zooAnimals = [];

  try {
    print('Adding animals to the zoo...\n');
    zooAnimals.add(Lion('Mufasa', 10.0));
    zooAnimals.add(Elephant('Hathi mere sathi', 20.0));
    zooAnimals.add(Parrot('Mithu', 10));

    for (var animal in zooAnimals) {
      print('=== ${animal.getName()} ===');

      if (animal is Lion) {
        print('Mane Size: ${animal.maneSize} cm');
      } else if (animal is Elephant) {
        print('Trunk Length: ${animal.trunkLength} cm');
      } else if (animal is Parrot) {
        print('Vocabulary Size: ${animal.vocabularySize} words');
      }

      animal.makeSound();
      print('');
    }
  } catch (e) {
    print('Error: $e');
  }
}
