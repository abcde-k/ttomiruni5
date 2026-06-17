import 'package:calender_sheduler/component/pixel_face.dart';
import 'package:calender_sheduler/component/pixel_widgets.dart';
import 'package:calender_sheduler/const/colors.dart';
import 'package:calender_sheduler/model/friend_status.dart';
import 'package:calender_sheduler/model/pressure_level.dart';
import 'package:flutter/material.dart';

// 친구목록 화면입니다.
// 친구 이름과 각 친구의 압박도 상태를 한 줄씩 보여 줍니다.
class FriendScreen extends StatelessWidget {
  const FriendScreen({
    super.key,
    required this.friends,
    required this.onHomeTap,
    required this.onAddFriend,
  });

  final List<FriendStatus> friends;
  final VoidCallback onHomeTap;
  final VoidCallback onAddFriend;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // 작은 화면에서는 행 간격과 버튼 크기를 줄여 한 화면에 맞춥니다.
        final compact = constraints.maxHeight < 560;
        return Column(
          key: key,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                const Icon(
                  Icons.diversity_3,
                  color: DdomiruniColors.purple,
                  size: 38,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    '친구목록',
                    style: TextStyle(
                      color: DdomiruniColors.navy,
                      fontWeight: FontWeight.w900,
                      fontSize: compact ? 27 : 33,
                    ),
                  ),
                ),
                SizedBox(
                  width: compact ? 94 : 110,
                  child: PixelActionButton(
                    label: '친구추가',
                    icon: Icons.add,
                    color: DdomiruniColors.purple,
                    compact: true,
                    onTap: onAddFriend,
                  ),
                ),
              ],
            ),
            SizedBox(height: compact ? 10 : 14),
            Expanded(
              child: PixelCard(
                padding: EdgeInsets.all(compact ? 10 : 14),
                child: friends.isEmpty
                    ? const Center(
                        child: Text(
                          '등록된 친구가 없습니다.',
                          style: TextStyle(
                            color: DdomiruniColors.muted,
                            fontWeight: FontWeight.w800,
                            fontSize: 17,
                          ),
                        ),
                      )
                    : ListView.separated(
                        // 친구 데이터가 있으면 한 명씩 _FriendRow로 표시합니다.
                        itemCount: friends.length,
                        itemBuilder: (context, index) {
                          return _FriendRow(
                            friend: friends[index],
                            compact: compact,
                          );
                        },
                        separatorBuilder: (context, index) =>
                            SizedBox(height: compact ? 8 : 12),
                      ),
              ),
            ),
            SizedBox(height: compact ? 8 : 10),
            Center(
              child: SizedBox(
                width: compact ? 112 : 128,
                child: PixelActionButton(
                  label: '홈',
                  icon: Icons.home,
                  color: DdomiruniColors.activeBlue,
                  compact: true,
                  onTap: onHomeTap,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

// 친구 한 명을 표시하는 행입니다.
// 왼쪽에는 아바타, 가운데에는 이름, 오른쪽에는 압박도 얼굴과 상태명을 보여 줍니다.
class _FriendRow extends StatelessWidget {
  const _FriendRow({required this.friend, required this.compact});

  final FriendStatus friend;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(minHeight: compact ? 66 : 78),
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 10 : 14,
        vertical: compact ? 8 : 10,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: DdomiruniColors.lineBlue, width: 2),
      ),
      child: Row(
        children: [
          _PixelAvatar(seed: friend.id, compact: compact),
          SizedBox(width: compact ? 10 : 14),
          Expanded(
            child: Text(
              friend.name,
              style: TextStyle(
                color: DdomiruniColors.navy,
                fontSize: compact ? 18 : 21,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
          SizedBox.square(
            dimension: compact ? 38 : 44,
            child: PixelFace(level: friend.level, small: true),
          ),
          SizedBox(width: compact ? 6 : 10),
          SizedBox(
            width: compact ? 48 : 54,
            child: Text(
              friend.level.label,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: friend.level.textColor,
                fontWeight: FontWeight.w900,
                fontSize: compact ? 15 : 18,
              ),
            ),
          ),
          const Icon(
            Icons.chevron_right,
            color: DdomiruniColors.activeBlue,
            size: 28,
          ),
        ],
      ),
    );
  }
}

// 친구마다 다른 픽셀 아바타를 보여 주는 위젯입니다.
class _PixelAvatar extends StatelessWidget {
  const _PixelAvatar({required this.seed, required this.compact});

  final int seed;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: compact ? 48 : 58,
      child: CustomPaint(painter: _PixelAvatarPainter(seed)),
    );
  }
}

// 사각형 픽셀 조각을 여러 개 그려 간단한 사람 얼굴을 만드는 Painter입니다.
class _PixelAvatarPainter extends CustomPainter {
  const _PixelAvatarPainter(this.seed);

  final int seed;

  @override
  void paint(Canvas canvas, Size size) {
    // 14x14 격자를 기준으로 좌표를 잡아 픽셀 그림처럼 보이게 합니다.
    final b = size.shortestSide / 14;
    final origin = Offset(
      (size.width - b * 14) / 2,
      (size.height - b * 14) / 2,
    );
    final shirtColors = [
      const Color(0xFF5DA7FF),
      const Color(0xFFFFC34C),
      const Color(0xFF45C978),
      const Color(0xFFFF6A59),
    ];
    final hairColors = [
      const Color(0xFF4B2E28),
      const Color(0xFF2F3138),
      const Color(0xFF6B3D2E),
      const Color(0xFF1F2530),
    ];
    final shirt = shirtColors[seed % shirtColors.length];
    final hair = hairColors[seed % hairColors.length];
    const skin = Color(0xFFFFD3A9);

    // 네모 한 칸을 칠할 때 쓰는 Paint입니다.
    Paint paint(Color color) {
      return Paint()
        ..color = color
        ..isAntiAlias = false;
    }

    // x, y 위치에 w*h 크기의 픽셀 블록을 그리는 함수입니다.
    void px(int x, int y, Color color, [int w = 1, int h = 1]) {
      canvas.drawRect(
        Rect.fromLTWH(origin.dx + x * b, origin.dy + y * b, w * b, h * b),
        paint(color),
      );
    }

    // 아래부터 옷, 얼굴, 머리, 눈, 입 순서로 픽셀을 쌓아 그립니다.
    px(3, 10, shirt, 8, 3);
    px(2, 12, DdomiruniColors.navy, 10, 1);
    px(4, 4, skin, 6, 6);
    px(3, 5, skin, 1, 3);
    px(10, 5, skin, 1, 3);
    px(4, 3, hair, 6, 2);
    px(3, 4, hair, 2, 2);
    px(9, 4, hair, 2, 2);
    px(5, 6, DdomiruniColors.navy);
    px(8, 6, DdomiruniColors.navy);
    px(6, 8, DdomiruniColors.navy, 2, 1);
    px(4, 4, DdomiruniColors.navy, 1, 6);
    px(9, 4, DdomiruniColors.navy, 1, 6);
    px(5, 9, DdomiruniColors.navy, 4, 1);
  }

  @override
  bool shouldRepaint(covariant _PixelAvatarPainter oldDelegate) {
    return oldDelegate.seed != seed;
  }
}
