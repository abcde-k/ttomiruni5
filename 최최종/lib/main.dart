import 'package:calender_sheduler/const/colors.dart';
import 'package:calender_sheduler/screen/app_cover_screen.dart';
import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart';

// Flutter 앱이 처음 시작되는 지점입니다.
Future<void> main() async {
  // 날짜 포맷 초기화 전에 Flutter 엔진과 위젯 시스템을 사용할 수 있게 준비합니다.
  WidgetsFlutterBinding.ensureInitialized();

  // 달력 요일과 날짜를 한국어 기준으로 표시하기 위한 초기화입니다.
  await initializeDateFormatting('ko_KR');

  // 실제 앱 위젯을 화면에 올립니다.
  runApp(const CalendarSchedulerApp());
}

// 앱 전체의 테마와 첫 화면을 정하는 최상위 위젯입니다.
class CalendarSchedulerApp extends StatelessWidget {
  const CalendarSchedulerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // 오른쪽 위 debug 띠를 숨겨 제출용 화면처럼 보이게 합니다.
      debugShowCheckedModeBanner: false,
      title: '또미루니',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: DdomiruniColors.background,
        colorScheme: ColorScheme.fromSeed(
          seedColor: DdomiruniColors.activeBlue,
          brightness: Brightness.light,
        ),
        fontFamilyFallback: const [
          'Noto Sans KR',
          'Apple SD Gothic Neo',
          'Malgun Gothic',
        ],
      ),
      home: const AppCoverScreen(),
    );
  }
}
