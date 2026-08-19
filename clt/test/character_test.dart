import 'package:dragon_ball_app/data/character.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Character safely parses API JSON', () {
    final character = Character.fromJson({
      'id': 1,
      'name': 'Goku',
      'race': 'Saiyan',
      'gender': 'Male',
      'affiliation': 'Z Fighter',
      'ki': '60.000.000',
      'maxKi': '90 Septillion',
      'image': 'https://example.com/goku.png',
      'description': 'The main hero.',
    });

    expect(character.id, 1);
    expect(character.name, 'Goku');
    expect(character.race, 'Saiyan');
    expect(character.maxKi, '90 Septillion');
  });
}
