import 'package:calender_sheduler/const/colors.dart';
import 'package:flutter/material.dart';

// 앱 전체 배경을 담당하는 위젯입니다.
// 하늘색 그라데이션, 구름, 반짝이를 뒤에 깔고 child 화면을 위에 올립니다.
class PixelBackground extends StatelessWidget {
  const PixelBackground({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // 화면 전체에 들어가는 부드러운 배경색입니다.
        const Positioned.fill(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xFFCDEBFF),
                  Color(0xFFFFFDF8),
                  Color(0xFFEAF7FF),
                ],
              ),
            ),
            child: SizedBox.expand(),
          ),
        ),
        const Positioned(left: 24, top: 28, child: PixelCloud(scale: 0.9)),
        const Positioned(left: 116, top: 40, child: PixelCloud(scale: 0.55)),
        const Positioned(
          right: 44,
          top: 32,
          child: Sparkle(color: Color(0xFFFFCF35), size: 26),
        ),
        const Positioned(
          right: 24,
          top: 64,
          child: Sparkle(color: Color(0xFFFFCF35), size: 22),
        ),
        child,
      ],
    );
  }
}

// 네모 블록을 쌓아서 만든 구름 장식입니다.
class PixelCloud extends StatelessWidget {
  const PixelCloud({super.key, this.scale = 1});

  final double scale;

  @override
  Widget build(BuildContext context) {
    // scale 값을 바꾸면 같은 픽셀 구름을 다른 크기로 재사용할 수 있습니다.
    final block = 9.0 * scale;
    return SizedBox(
      width: block * 8,
      height: block * 4,
      child: Stack(
        children: [
          _square(block, block * 1, block * 2),
          _square(block, block * 2, block * 1),
          _square(block, block * 3, block * 0),
          _square(block, block * 4, block * 0),
          _square(block, block * 5, block * 1),
          _square(block, block * 6, block * 2),
          _square(block, block * 2, block * 2),
          _square(block, block * 3, block * 2),
          _square(block, block * 4, block * 2),
          _square(block, block * 5, block * 2),
        ],
      ),
    );
  }

  // 구름을 구성하는 흰색 사각형 한 칸입니다.
  Widget _square(double block, double left, double top) {
    return Positioned(
      left: left,
      top: top,
      child: Container(width: block, height: block, color: Colors.white),
    );
  }
}

// 작은 십자 반짝이 장식입니다.
class Sparkle extends StatelessWidget {
  const Sparkle({super.key, required this.color, required this.size});

  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(size: Size.square(size), painter: SparklePainter(color));
  }
}

// Sparkle 위젯의 실제 선을 그리는 Painter입니다.
class SparklePainter extends CustomPainter {
  const SparklePainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.square;
    final center = Offset(size.width / 2, size.height / 2);
    canvas.drawLine(
      Offset(center.dx, 2),
      Offset(center.dx, size.height - 2),
      paint,
    );
    canvas.drawLine(
      Offset(2, center.dy),
      Offset(size.width - 2, center.dy),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// 픽셀 스타일 테두리와 그림자가 들어간 공통 카드입니다.
class PixelCard extends StatelessWidget {
  const PixelCard({
    super.key,
    required this.child,
    this.onTap,
    this.padding = const EdgeInsets.all(16),
    this.accentColor = DdomiruniColors.lineBlue,
  });

  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsets padding;
  final Color accentColor;

  @override
  Widget build(BuildContext context) {
    // 카드 모양 자체를 먼저 만들고, onTap이 있으면 InkWell로 감싸서 클릭 가능하게 만듭니다.
    final card = Container(
      padding: padding,
      decoration: BoxDecoration(
        color: DdomiruniColors.paper,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: accentColor, width: 2),
        boxShadow: [
          BoxShadow(
            color: accentColor.withValues(alpha: 0.55),
            offset: const Offset(3, 3),
            blurRadius: 0,
          ),
        ],
      ),
      child: child,
    );

    if (onTap == null) {
      return card;
    }

    return InkWell(
      borderRadius: BorderRadius.circular(8),
      onTap: onTap,
      child: card,
    );
  }
}

// 앱에서 반복해서 쓰는 아이콘+텍스트 버튼입니다.
class PixelActionButton extends StatelessWidget {
  const PixelActionButton({
    super.key,
    required this.label,
    required this.icon,
    required this.color,
    required this.onTap,
    this.compact = false,
  });

  final String label;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(8),
      onTap: onTap,
      child: Container(
        height: compact ? 38 : 50,
        padding: EdgeInsets.symmetric(horizontal: compact ? 12 : 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: color, width: 2),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: compact ? 22 : 24),
            SizedBox(width: compact ? 4 : 8),
            Flexible(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  label,
                  maxLines: 1,
                  style: TextStyle(
                    color: compact ? DdomiruniColors.navy : color,
                    fontWeight: FontWeight.w900,
                    fontSize: compact ? 15 : 17,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// 상단 메뉴의 큰 네모 버튼 한 개입니다.
class MenuTile extends StatelessWidget {
  const MenuTile({
    super.key,
    required this.label,
    required this.icon,
    required this.color,
    required this.active,
    required this.onTap,
    this.compact = false,
  });

  final String label;
  final IconData icon;
  final Color color;
  final bool active;
  final VoidCallback onTap;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(8),
      onTap: onTap,
      child: Container(
        height: compact ? 96 : 120,
        padding: EdgeInsets.symmetric(
          horizontal: 8,
          vertical: compact ? 8 : 12,
        ),
        decoration: BoxDecoration(
          color: DdomiruniColors.paper,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: active ? color : DdomiruniColors.lineBlue,
            width: active ? 3 : 2,
          ),
          boxShadow: [
            BoxShadow(
              color: active
                  ? color.withValues(alpha: 0.22)
                  : const Color(0xFFB8DCFF),
              offset: const Offset(3, 3),
              blurRadius: 0,
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: compact ? 34 : 44, color: color),
            SizedBox(height: compact ? 8 : 12),
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                label,
                maxLines: 1,
                style: TextStyle(
                  color: DdomiruniColors.navy,
                  fontWeight: FontWeight.w900,
                  fontSize: compact ? 17 : 20,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// 홈 상단의 일정 추가, 캘린더, 친구목록 메뉴입니다.
class TopMenu extends StatelessWidget {
  const TopMenu({
    super.key,
    required this.selectedTab,
    required this.onAddTap,
    required this.onTabTap,
    this.compact = false,
  });

  final int selectedTab;
  final VoidCallback onAddTap;
  final ValueChanged<int> onTabTap;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: MenuTile(
            label: '일정 추가',
            icon: Icons.add_box,
            color: DdomiruniColors.green,
            active: false,
            onTap: onAddTap,
            compact: compact,
          ),
        ),
        SizedBox(width: compact ? 8 : 12),
        Expanded(
          child: MenuTile(
            label: '캘린더',
            icon: Icons.calendar_month,
            color: DdomiruniColors.activeBlue,
            active: selectedTab == 1,
            onTap: () => onTabTap(1),
            compact: compact,
          ),
        ),
        SizedBox(width: compact ? 8 : 12),
        Expanded(
          child: MenuTile(
            label: '친구목록',
            icon: Icons.groups,
            color: DdomiruniColors.purple,
            active: selectedTab == 2,
            onTap: () => onTabTap(2),
            compact: compact,
          ),
        ),
      ],
    );
  }
}

// 입력창을 앱의 픽셀 스타일과 맞추기 위한 공통 Decoration 함수입니다.
InputDecoration pixelInputDecoration(String label, String hint) {
  return InputDecoration(
    labelText: label,
    hintText: hint,
    labelStyle: const TextStyle(
      color: DdomiruniColors.muted,
      fontWeight: FontWeight.w700,
    ),
    hintStyle: const TextStyle(color: Color(0xFFB5B8C7)),
    filled: true,
    fillColor: Colors.white,
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: const BorderSide(color: DdomiruniColors.lineBlue, width: 2),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: const BorderSide(color: DdomiruniColors.activeBlue, width: 2),
    ),
  );
}

// 화면 맨 아래 방 바닥, 화분, 책 장식을 담당합니다.
class RoomFooter extends StatelessWidget {
  const RoomFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 54,
      decoration: const BoxDecoration(
        color: DdomiruniColors.floor,
        border: Border(top: BorderSide(color: Color(0xFFB8D9FF), width: 2)),
      ),
      child: Stack(
        children: [
          Positioned.fill(child: CustomPaint(painter: FloorPainter())),
          const Positioned(left: 14, bottom: 6, child: PixelPlant()),
          const Positioned(right: 16, bottom: 5, child: PixelBooks()),
        ],
      ),
    );
  }
}

// 왼쪽 아래 화분 장식입니다.
class PixelPlant extends StatelessWidget {
  const PixelPlant({super.key});

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      width: 38,
      height: 42,
      child: CustomPaint(painter: _PixelPlantPainter()),
    );
  }
}

// 화분을 사각형 픽셀로 그리는 Painter입니다.
class _PixelPlantPainter extends CustomPainter {
  const _PixelPlantPainter();

  @override
  void paint(Canvas canvas, Size size) {
    // 10칸 격자를 기준으로 화분과 잎을 그립니다.
    final b = size.width / 10;
    final pot = Paint()..color = const Color(0xFFD06B45);
    final potDark = Paint()..color = const Color(0xFF8C3F2D);
    final leaf = Paint()..color = const Color(0xFF44C06B);
    final leafDark = Paint()..color = const Color(0xFF21894B);
    final line = Paint()..color = DdomiruniColors.navy;

    // x, y 위치에 w*h 크기의 픽셀 사각형을 그립니다.
    void px(int x, int y, int w, int h, Paint paint) {
      canvas.drawRect(Rect.fromLTWH(x * b, y * b, w * b, h * b), paint);
    }

    px(3, 7, 5, 2, pot);
    px(4, 9, 3, 1, potDark);
    px(2, 6, 7, 1, line);
    px(3, 7, 1, 2, line);
    px(7, 7, 1, 2, line);
    px(4, 3, 2, 3, leaf);
    px(2, 4, 3, 2, leafDark);
    px(6, 3, 3, 2, leaf);
    px(5, 1, 2, 3, leafDark);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// 오른쪽 아래 책 더미 장식입니다.
class PixelBooks extends StatelessWidget {
  const PixelBooks({super.key});

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      width: 46,
      height: 42,
      child: CustomPaint(painter: _PixelBooksPainter()),
    );
  }
}

// 책 더미를 사각형 픽셀로 그리는 Painter입니다.
class _PixelBooksPainter extends CustomPainter {
  const _PixelBooksPainter();

  @override
  void paint(Canvas canvas, Size size) {
    // 12칸 격자를 기준으로 책 세 권을 쌓아 그립니다.
    final b = size.width / 12;
    final line = Paint()..color = DdomiruniColors.navy;
    final red = Paint()..color = const Color(0xFFFF7A9B);
    final blue = Paint()..color = const Color(0xFF65B8FF);
    final yellow = Paint()..color = const Color(0xFFFFCF35);
    final page = Paint()..color = Colors.white;

    // 작은 픽셀 사각형을 그리는 함수입니다.
    void px(int x, int y, int w, int h, Paint paint) {
      canvas.drawRect(Rect.fromLTWH(x * b, y * b, w * b, h * b), paint);
    }

    // 책 한 권을 그리는 함수입니다.
    void book(int x, int y, int w, Paint color) {
      px(x, y, w, 2, color);
      px(x + 1, y + 2, w, 1, page);
      px(x, y, 1, 3, line);
      px(x + w, y, 1, 3, line);
      px(x, y + 3, w + 1, 1, line);
    }

    book(2, 1, 7, red);
    book(1, 4, 8, blue);
    book(3, 7, 7, yellow);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// 바닥의 체크무늬 타일을 그리는 Painter입니다.
class FloorPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    // 행과 열을 번갈아 칠해서 연한 타일 무늬를 만듭니다.
    final paint = Paint()..color = Colors.white.withValues(alpha: 0.34);
    const tile = 34.0;
    for (var row = 0; row < 3; row++) {
      for (var col = 0; col < size.width / tile + 1; col++) {
        if ((row + col) % 2 == 0) {
          canvas.drawRect(
            Rect.fromLTWH(col * tile, row * 18.0, tile, 18),
            paint,
          );
        }
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
