import 'package:calender_sheduler/model/pressure_level.dart';

// 친구목록에 표시할 친구 한 명의 정보입니다.
// 친구 이름과 현재 압박도 상태를 함께 저장합니다.
class FriendStatus {
  const FriendStatus({
    required this.id,
    required this.name,
    required this.level,
  });

  final int id;
  final String name;
  final PressureLevel level;
}
