import 'package:flutter/material.dart';

// 앱에서 사용하는 압박도 단계입니다.
// enum의 순서가 화면 하단 상태 막대의 표시 순서와 그대로 연결됩니다.
enum PressureLevel { godLife, relaxed, caution, crisis, disaster }

// 압박도 단계별로 화면에 필요한 글자, 색상, 보조 문구를 모아 둔 확장 기능입니다.
// 같은 값을 여러 화면에서 반복해서 쓰지 않도록 한 곳에서 관리합니다.
extension PressureLevelInfo on PressureLevel {
  String get label {
    return switch (this) {
      PressureLevel.godLife => '갓생',
      PressureLevel.relaxed => '여유',
      PressureLevel.caution => '주의',
      PressureLevel.crisis => '위기',
      PressureLevel.disaster => '재난',
    };
  }

  String get subtitle {
    return switch (this) {
      PressureLevel.godLife => '마감까지 여유 있어요!',
      PressureLevel.relaxed => '아직 여유가 있지만 페이스를 지켜요.',
      PressureLevel.caution => '마감까지 힘내요!',
      PressureLevel.crisis => '오늘 미루면 내일이 꽤 무거워져요.',
      PressureLevel.disaster => '지금 바로 하나부터 처리해야 해요.',
    };
  }

  Color get faceColor {
    return switch (this) {
      PressureLevel.godLife => const Color(0xFFA9E86D),
      PressureLevel.relaxed => const Color(0xFFE4E95B),
      PressureLevel.caution => const Color(0xFFFFD64D),
      PressureLevel.crisis => const Color(0xFFFF786D),
      PressureLevel.disaster => const Color(0xFF5B6068),
    };
  }

  Color get borderColor {
    return switch (this) {
      PressureLevel.godLife => const Color(0xFF48AE50),
      PressureLevel.relaxed => const Color(0xFF9BB83A),
      PressureLevel.caution => const Color(0xFFE99F00),
      PressureLevel.crisis => const Color(0xFFD8473F),
      PressureLevel.disaster => const Color(0xFF20232A),
    };
  }

  Color get softColor {
    return switch (this) {
      PressureLevel.godLife => const Color(0xFFEFFFF1),
      PressureLevel.relaxed => const Color(0xFFFFFFD8),
      PressureLevel.caution => const Color(0xFFFFF3C7),
      PressureLevel.crisis => const Color(0xFFFFE4E3),
      PressureLevel.disaster => const Color(0xFFE7E9ED),
    };
  }

  Color get textColor {
    return switch (this) {
      PressureLevel.godLife => const Color(0xFF40A947),
      PressureLevel.relaxed => const Color(0xFF8BAB27),
      PressureLevel.caution => const Color(0xFFF0A000),
      PressureLevel.crisis => const Color(0xFFD83F3F),
      PressureLevel.disaster => const Color(0xFF242830),
    };
  }
}

// 시각, 분, 초를 제거하고 날짜만 비교하기 위해 쓰는 함수입니다.
DateTime dateOnly(DateTime value) {
  return DateTime(value.year, value.month, value.day);
}

// 달력에서 같은 날짜인지 확인할 때 사용하는 함수입니다.
bool isSameDate(DateTime a, DateTime b) {
  return a.year == b.year && a.month == b.month && a.day == b.day;
}

// 공부량 숫자를 사용자가 읽기 좋은 문자열로 바꾸는 함수입니다.
String formatAmount(double amount, String unit) {
  final text = amount == amount.roundToDouble()
      ? amount.toInt().toString()
      : amount.toStringAsFixed(1);
  return '$text$unit';
}
