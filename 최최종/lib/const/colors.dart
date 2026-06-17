import 'package:flutter/material.dart';

// 앱 전체에서 반복해서 사용하는 색상을 모아 둔 클래스입니다.
// 한 곳에서 색상을 관리하면 화면마다 색이 달라지는 실수를 줄일 수 있습니다.
class DdomiruniColors {
  static const navy = Color(0xFF101932);
  static const muted = Color(0xFF73768D);
  static const lineBlue = Color(0xFFAED4FF);
  static const activeBlue = Color(0xFF4C8CF5);
  static const background = Color(0xFFF9FBFF);
  static const paper = Color(0xFFFFFEFB);
  static const floor = Color(0xFFDDF2FF);
  static const green = Color(0xFF28A765);
  static const purple = Color(0xFF8E5DDA);
  static const warning = Color(0xFFFFC83D);
  static const danger = Color(0xFFE95C62);
}

// 아래 값들은 기존 코드팩토리 예제 컴포넌트와 호환되도록 남겨 둔 색상 별칭입니다.
const PRIMARY_COLOR = DdomiruniColors.activeBlue;
final LIGHT_GREY_COLOR = Colors.grey[200]!;
final DARK_GREY_COLOR = Colors.grey[600]!;
final TEXT_FIELD_FILL_COLOR = Colors.grey[300]!;
