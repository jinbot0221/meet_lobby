import 'package:flutter_test/flutter_test.dart';
import 'package:meet_lobby/main.dart';

void main() {
  testWidgets('shows target games on home screen', (tester) async {
    await tester.pumpWidget(const MeetLobbyApp());

    expect(find.text('리그 오브 레전드 (LoL)'), findsOneWidget);
    expect(find.text('발로란트'), findsOneWidget);
    expect(find.text('오버워치'), findsOneWidget);
    expect(find.text('로스트아크'), findsOneWidget);
    expect(find.text('아이온'), findsOneWidget);
  });

  testWidgets('like action creates match visible in matches tab', (tester) async {
    await tester.pumpWidget(const MeetLobbyApp());

    await tester.tap(find.widgetWithText(FilledButton, '좋아요').first);
    await tester.pumpAndSettle();

    await tester.tap(find.text('매치'));
    await tester.pumpAndSettle();

    expect(find.text('매치된 유저'), findsOneWidget);
    expect(find.text('라스트힐러'), findsOneWidget);
  });
}
