import 'package:calender_sheduler/main.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';

void main() {
  setUpAll(() async {
    await initializeDateFormatting('ko_KR');
  });

  testWidgets('Ddomiruni opens pressure home screen', (tester) async {
    await tester.pumpWidget(const CalendarSchedulerApp());
    await tester.pump(const Duration(milliseconds: 1300));
    await tester.pumpAndSettle();

    expect(find.text('오늘의 압박도'), findsOneWidget);
    expect(find.text('캘린더'), findsOneWidget);
    expect(find.text('친구목록'), findsOneWidget);

    await tester.tap(find.text('캘린더'));
    await tester.pumpAndSettle();
    expect(find.text('2026년 6월'), findsOneWidget);
    expect(find.text('홈'), findsOneWidget);

    await tester.tap(find.text('홈'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('친구목록'));
    await tester.pumpAndSettle();
    expect(find.text('신승민'), findsOneWidget);
    expect(find.text('김은민'), findsOneWidget);
    expect(find.text('관심이 필요한 친구'), findsNothing);
  });
}
