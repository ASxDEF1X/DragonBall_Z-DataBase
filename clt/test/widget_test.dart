import 'package:dragon_ball_app/app.dart';
import 'package:dragon_ball_app/data/character.dart';
import 'package:dragon_ball_app/data/characters_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('shows characters and filters them by search', (tester) async {
    await tester.pumpWidget(DragonBallApp(repository: _FakeRepository()));
    await tester.pumpAndSettle();

    expect(find.text('ВЫБЕРИ\nБОЙЦА'), findsOneWidget);
    expect(find.text('GOKU'), findsOneWidget);
    expect(find.text('BULMA'), findsOneWidget);

    await tester.enterText(find.byKey(const Key('character_search')), 'Goku');
    await tester.pump();

    expect(find.text('GOKU'), findsOneWidget);
    expect(find.text('BULMA'), findsNothing);
  });
}

class _FakeRepository implements CharactersRepository {
  @override
  Future<List<Character>> getCharacters() async => const [
    Character(
      id: 1,
      name: 'Goku',
      race: 'Saiyan',
      gender: 'Male',
      affiliation: 'Z Fighter',
      ki: '60.000.000',
      maxKi: '90 Septillion',
      imageUrl: '',
      description: 'The main hero.',
    ),
    Character(
      id: 4,
      name: 'Bulma',
      race: 'Human',
      gender: 'Female',
      affiliation: 'Z Fighter',
      ki: '0',
      maxKi: '0',
      imageUrl: '',
      description: 'A brilliant scientist.',
    ),
  ];
}
